# -*- coding: utf-8 -*-
"""
角色圖集批次斷點管理、檔案完整性核對與 HTTP 429 退避節流控制器：
1. 核對所有已入庫角色圖檔（PNG）、引擎中繼資料（.txt）與原始生成圖（gen/*.png）完整性，
   並記錄斷點位置（如第 5 批次 shopkeeper_454）至 checkpoint.json。
2. 捕捉 HTTP 429 / RESOURCE_EXHAUSTED 錯誤，解析官方回傳的重置時間（例如 3h36m20s 或 Retry-After）
   並進入休眠或寫入冷卻鎖定，搭配標準 Exponential Backoff 防止冷卻期間發出無效請求。
3. 將待生成清單切分為小批次（預設每批 4 角色）並提供批間／請求間隨機節流延遲（2～5 秒）。
"""

import argparse
import datetime
import json
import os
import random
import re
import sys
import time
from typing import Callable, Optional, TypeVar

from PIL import Image

# 確保能匯入同目錄下的 process_realistic_characters
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
if SCRIPT_DIR not in sys.path:
    sys.path.insert(0, SCRIPT_DIR)

import process_realistic_characters as prc
from process_realistic_characters import (
    CELL_OUT,
    GEN_DIR,
    MANIFEST_PATH,
    OUT_DIR,
    WORK_DIR,
    audit_sheet_file,
    find_gen_file,
)

CHECKPOINT_PATH = os.path.join(WORK_DIR, "checkpoint.json")
SI_MODE = False
T = TypeVar("T")


def configure_mode(si: bool) -> None:
    """依模式切換 Black Gate 或巨蛇之島 (SI) 的工作路徑與清單設定"""
    global SI_MODE, WORK_DIR, GEN_DIR, MANIFEST_PATH, OUT_DIR, CHECKPOINT_PATH
    SI_MODE = si
    if si:
        repo_root = os.path.dirname(SCRIPT_DIR)
        WORK_DIR = os.path.join(repo_root, "Tools", "si_characters_work")
        GEN_DIR = os.path.join(WORK_DIR, "gen")
        MANIFEST_PATH = os.path.join(WORK_DIR, "manifest_si.json")
        OUT_DIR = os.path.join(repo_root, "Redist", "Data", "RealisticCharacters_SI")
        CHECKPOINT_PATH = os.path.join(WORK_DIR, "checkpoint_si.json")
        # 同步更新 process_realistic_characters 全域路徑，確保 find_gen_file 搜尋正確目錄
        prc.WORK_DIR = WORK_DIR
        prc.GEN_DIR = GEN_DIR
        prc.MANIFEST_PATH = MANIFEST_PATH
        prc.OUT_DIR = OUT_DIR
    else:
        WORK_DIR = os.path.join(os.path.dirname(SCRIPT_DIR), "characters_work")
        GEN_DIR = os.path.join(WORK_DIR, "gen")
        MANIFEST_PATH = os.path.join(WORK_DIR, "manifest.json")
        OUT_DIR = os.path.join(os.path.dirname(SCRIPT_DIR), "..", "Redist", "Data", "RealisticCharacters")
        OUT_DIR = os.path.normpath(OUT_DIR)
        CHECKPOINT_PATH = os.path.join(WORK_DIR, "checkpoint.json")
        prc.WORK_DIR = WORK_DIR
        prc.GEN_DIR = GEN_DIR
        prc.MANIFEST_PATH = MANIFEST_PATH
        prc.OUT_DIR = OUT_DIR


def is_rate_limit_error(text: str) -> bool:
    """判斷錯誤訊息是否屬於 HTTP 429 / RESOURCE_EXHAUSTED 配額或限流錯誤"""
    if not text:
        return False
    lowered = text.lower()
    keywords = ("429", "resource_exhausted", "quota", "rate limit", "exhausted your capacity")
    return any(k in lowered for k in keywords)


def parse_reset_delay_seconds(text: str, buffer_seconds: int = 120) -> Optional[int]:
    """解析錯誤訊息內的配額重置倒數（支援 3h36m20s 複合格式與 Retry-After 秒數），並加上安全緩衝秒數"""
    if not text:
        return None

    # 優先匹配如 3h36m20s、12m5s、45s 等時間格式（至少要有 h/m/s 其中一項，且整體連續）
    duration_pattern = re.compile(
        r"(?:(?P<h>\d+)\s*h(?:\s*(?P<m>\d+)\s*m)?(?:\s*(?P<s>\d+)\s*s)?|"
        r"(?P<m2>\d+)\s*m(?:\s*(?P<s2>\d+)\s*s)?|"
        r"(?P<s3>\d+)\s*s)\b",
        re.IGNORECASE,
    )
    for match in duration_pattern.finditer(text):
        hours = int(match.group("h") or 0)
        minutes = int(match.group("m") or match.group("m2") or 0)
        seconds = int(match.group("s") or match.group("s2") or match.group("s3") or 0)
        total = hours * 3600 + minutes * 60 + seconds
        # 過濾掉與時間無關的誤匹配（例如單獨的數字必須明確帶單位，且至少大於 0）
        if total > 0:
            return total + buffer_seconds

    # 次之匹配 HTTP Retry-After: <seconds>
    retry_after = re.search(r"retry-after\s*[:=]\s*(\d+)", text, re.IGNORECASE)
    if retry_after:
        val = int(retry_after.group(1))
        if val > 0:
            return val + buffer_seconds

    return None


class RateLimitCooldownError(RuntimeError):
    """代表遭遇 429 配額限制且需要進入長時間休眠冷卻"""

    def __init__(self, message: str, sleep_seconds: float, cooldown_until: str):
        super().__init__(message)
        self.sleep_seconds = sleep_seconds
        self.cooldown_until = cooldown_until


class RetryBackoffController:
    """整合 HTTP 429 重置等待與標準指數退避（Exponential Backoff）的重試控制器"""

    def __init__(
        self,
        base_delay: float = 3.0,
        max_delay: float = 120.0,
        max_retries: int = 4,
        jitter_range: tuple[float, float] = (0.5, 2.0),
        rate_limit_buffer: int = 120,
    ):
        self.base_delay = base_delay
        self.max_delay = max_delay
        self.max_retries = max_retries
        self.jitter_range = jitter_range
        self.rate_limit_buffer = rate_limit_buffer

    def compute_delay(self, attempt: int, error_text: str = "") -> tuple[float, bool]:
        """計算下一次重試或冷卻需等待的秒數，並回傳 (等待秒數, 是否為 429 配額限制)"""
        if is_rate_limit_error(error_text):
            parsed = parse_reset_delay_seconds(error_text, buffer_seconds=self.rate_limit_buffer)
            wait_sec = float(parsed) if parsed is not None else float(self.max_delay)
            return wait_sec, True

        exp_delay = min(self.max_delay, self.base_delay * (2 ** max(0, attempt)))
        jitter = random.uniform(*self.jitter_range)
        return exp_delay + jitter, False

    def execute_with_backoff(
        self,
        fn: Callable[[], T],
        sleep_fn: Callable[[float], None] = time.sleep,
        sleep_on_429: bool = True,
        on_429_callback: Optional[Callable[[str, float], None]] = None,
    ) -> T:
        """執行目標操作：一般異常採用指數退避重試；遇 HTTP 429 則依解析重置時間休眠後再繼續"""
        last_err: Optional[Exception] = None
        for attempt in range(self.max_retries + 1):
            try:
                return fn()
            except Exception as exc:  # noqa: BLE001 - 統一攔截呼叫異常並依類型退避
                last_err = exc
                err_text = str(exc)
                delay, is_rl = self.compute_delay(attempt, err_text)

                if is_rl:
                    if on_429_callback is not None:
                        on_429_callback(err_text, delay)
                    if not sleep_on_429:
                        until_dt = datetime.datetime.now(datetime.timezone.utc).astimezone() + datetime.timedelta(
                            seconds=delay
                        )
                        raise RateLimitCooldownError(err_text, delay, until_dt.isoformat()) from exc
                    if attempt < self.max_retries:
                        print(f"[429 退避休眠] 偵測到 RESOURCE_EXHAUSTED，休眠 {delay:.1f} 秒後重試...", file=sys.stderr)
                        sleep_fn(delay)
                        continue
                    raise

                if attempt < self.max_retries:
                    print(f"[指數退避] 第 {attempt + 1} 次失敗 ({err_text})，等待 {delay:.2f} 秒...", file=sys.stderr)
                    sleep_fn(delay)
                else:
                    raise
        assert last_err is not None
        raise last_err


def load_manifest() -> list[dict]:
    with open(MANIFEST_PATH, "r", encoding="utf-8") as f:
        return json.load(f)


def load_checkpoint() -> dict:
    if os.path.exists(CHECKPOINT_PATH):
        with open(CHECKPOINT_PATH, "r", encoding="utf-8") as f:
            return json.load(f)
    return {}


def save_checkpoint(data: dict) -> None:
    os.makedirs(os.path.dirname(CHECKPOINT_PATH), exist_ok=True)
    with open(CHECKPOINT_PATH, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)


def verify_png_integrity(png_path: str) -> tuple[bool, Optional[str]]:
    """以 PIL verify 驗證 PNG 位元組無截斷損毀，並重新讀取核對實際圖像解析度"""
    try:
        with Image.open(png_path) as im:
            im.verify()
        with Image.open(png_path) as im2:
            im2.load()
            if im2.size[0] <= 0 or im2.size[1] <= 0:
                return False, f"無效尺寸 {im2.size}"
        return True, None
    except Exception as exc:  # noqa: BLE001
        return False, f"PNG 損毀: {exc}"


def verify_txt_metadata(txt_path: str, expected_logical_cell: Optional[float]) -> tuple[bool, Optional[str]]:
    """核對引擎載入所需的 .txt 中繼資料（walk 4 與 logical_cell 數值）是否完整且一致"""
    if not os.path.exists(txt_path):
        return False, "遺失 .txt 中繼資料"
    try:
        content = open(txt_path, "r", encoding="utf-8").read()
    except Exception as exc:  # noqa: BLE001
        return False, f"無法讀取 .txt: {exc}"

    has_walk = False
    parsed_cell: Optional[float] = None
    for raw_line in content.splitlines():
        line = raw_line.strip()
        if line == "walk 4":
            has_walk = True
        elif line.startswith("logical_cell "):
            try:
                parsed_cell = float(line.split()[1])
            except (IndexError, ValueError):
                return False, f"logical_cell 格式錯誤: {line}"

    if not has_walk:
        return False, "缺少 'walk 4' 宣告"
    if parsed_cell is None:
        return False, "缺少 'logical_cell' 數值"
    if expected_logical_cell is not None and abs(parsed_cell - float(expected_logical_cell)) > 0.02:
        return False, f"logical_cell 不符 (檔案={parsed_cell}, 清單={expected_logical_cell})"
    return True, None


def chunk_list(items: list[str], batch_size: int) -> list[list[str]]:
    return [items[i : i + batch_size] for i in range(0, len(items), batch_size)]


def verify_checkpoint(
    breakpoint_stem: Optional[str] = None,
    batch_num: int = 5,
    cooldown_until: Optional[str] = None,
    batch_size: int = 4,
) -> tuple[bool, dict]:
    """全面核對所有已完成角色的圖檔、中繼資料、原始生成圖與重複副本同步狀態，並更新斷點紀錄"""
    manifest = load_manifest()
    prev_cp = load_checkpoint()

    completed_unique: list[str] = []
    completed_duplicates: list[str] = []
    pending_unique: list[dict] = []
    anomalies: list[dict] = []

    unique_entries = [m for m in manifest if not m.get("duplicate_of")]
    dup_entries = [m for m in manifest if m.get("duplicate_of")]

    # 先核對所有唯一角色
    for entry in unique_entries:
        stem = entry["stem"]
        out_png = os.path.join(OUT_DIR, entry["rel"].replace("/", os.sep))
        out_txt = os.path.splitext(out_png)[0] + ".txt"

        if SI_MODE and entry.get("source") == "si_native_vga_hd":
            # SI 專屬角色須已產出 gen/ 才算完成真人寫實化升級，否則列為待升級
            gen_path = find_gen_file(stem)
            if not gen_path:
                pending_unique.append(entry)
                continue
            if not os.path.exists(out_png):
                if os.path.exists(out_txt):
                    anomalies.append({"stem": stem, "rel": entry["rel"], "issue": "僅存 .txt 但缺少 .png 圖檔"})
                pending_unique.append(entry)
                continue
        elif not os.path.exists(out_png):
            # 若存在孤立 .txt 但缺 .png，視為漏圖異常
            if os.path.exists(out_txt):
                anomalies.append({"stem": stem, "rel": entry["rel"], "issue": "僅存 .txt 但缺少 .png 圖檔"})
            pending_unique.append(entry)
            continue

        # 1. 核對成品 PNG 完整度與品質稽核
        ok_img, err_img = verify_png_integrity(out_png)
        if not ok_img:
            anomalies.append({"stem": stem, "rel": entry["rel"], "issue": err_img})
        else:
            ok_audit, issues_audit = audit_sheet_file(out_png)
            if not ok_audit:
                anomalies.append({"stem": stem, "rel": entry["rel"], "issue": f"稽核失敗: {issues_audit}"})

        # 2. 核對 .txt 中繼資料
        ok_txt, err_txt = verify_txt_metadata(out_txt, entry.get("logical_cell"))
        if not ok_txt:
            anomalies.append({"stem": stem, "rel": entry["rel"], "issue": err_txt})

        # 3. 核對 gen/ 原始生成圖是否留存且完整（SI 沿用 BG 像素一致角色免檢查 SI gen/）
        require_gen = not (SI_MODE and entry.get("source") == "bg_pixel_match")
        if require_gen:
            gen_path = find_gen_file(stem)
            if not gen_path:
                anomalies.append({"stem": stem, "rel": entry["rel"], "issue": "缺少 gen 原始圖檔"})
            else:
                ok_gen, err_gen = verify_png_integrity(gen_path)
                if not ok_gen:
                    anomalies.append({"stem": stem, "rel": entry["rel"], "issue": f"原始圖檔損毀: {err_gen}"})

        completed_unique.append(stem)

    # 再核對所有重複副本：若來源主檔已就緒，副本也必須存在且一致
    completed_set = set(completed_unique)
    rel_to_stem = {m["rel"]: m["stem"] for m in unique_entries}
    for entry in dup_entries:
        dup_of = entry["duplicate_of"]
        src_stem = rel_to_stem.get(dup_of)
        src_png = os.path.join(OUT_DIR, dup_of.replace("/", os.sep))
        dst_png = os.path.join(OUT_DIR, entry["rel"].replace("/", os.sep))
        dst_txt = os.path.splitext(dst_png)[0] + ".txt"

        src_ready = (src_stem in completed_set) if SI_MODE else True
        if src_ready and os.path.exists(src_png):
            if not os.path.exists(dst_png):
                anomalies.append(
                    {"stem": entry["stem"], "rel": entry["rel"], "issue": f"主檔 {dup_of} 已就緒但漏同步副本"}
                )
                continue
            ok_img, err_img = verify_png_integrity(dst_png)
            if not ok_img:
                anomalies.append({"stem": entry["stem"], "rel": entry["rel"], "issue": f"副本 {err_img}"})
            ok_txt, err_txt = verify_txt_metadata(dst_txt, entry.get("logical_cell"))
            if not ok_txt:
                anomalies.append({"stem": entry["stem"], "rel": entry["rel"], "issue": f"副本 {err_txt}"})
            if os.path.getsize(src_png) != os.path.getsize(dst_png):
                anomalies.append({"stem": entry["stem"], "rel": entry["rel"], "issue": f"副本與主檔 {dup_of} 大小不一致"})
            completed_duplicates.append(entry["stem"])

    # 將待處理角色排序（SI 模式下依 P1_core_npc -> P2 -> P3_monster 與 shape_id 排序）並標記斷點位置
    if SI_MODE:
        prio_order = {"P1_core_npc": 0, "P2_town_npc": 1, "P3_monster": 2}
        pending_unique.sort(key=lambda m: (prio_order.get(m.get("priority"), 9), int(m.get("shape_id", 0))))
    pending_stems = [m["stem"] for m in pending_unique]
    if breakpoint_stem is None:
        breakpoint_stem = pending_stems[0] if pending_stems else None

    if breakpoint_stem and breakpoint_stem in pending_stems:
        idx = pending_stems.index(breakpoint_stem)
        # 確保斷點排在待處理佇列首位，優先從斷點接續
        pending_stems = pending_stems[idx:] + pending_stems[:idx]

    effective_cooldown = cooldown_until if cooldown_until is not None else prev_cp.get("cooldown_until")
    now_iso = datetime.datetime.now(datetime.timezone.utc).astimezone().isoformat()

    checkpoint_data = {
        "updated_at": now_iso,
        "breakpoint_batch": batch_num,
        "breakpoint_stem": breakpoint_stem,
        "total_manifest_files": len(manifest),
        "total_unique_characters": len(unique_entries),
        "verified_completed_files": len(completed_unique) + len(completed_duplicates),
        "verified_unique_characters": len(completed_unique),
        "verified_duplicates": len(completed_duplicates),
        "pending_unique_count": len(pending_stems),
        "corrupted_or_missing_metadata": anomalies,
        "cooldown_until": effective_cooldown,
        "last_429_error": prev_cp.get("last_429_error"),
        "rate_limit_policy": {
            "batch_size": batch_size,
            "inter_request_delay_sec": [2, 5],
            "inter_batch_delay_sec": [3, 5],
            "backoff_base_sec": 3,
            "backoff_max_sec": 120,
            "rate_limit_buffer_sec": 120,
            "on_429": "parse_reset_and_sleep",
        },
        "completed_unique_stems": completed_unique,
        "completed_duplicate_stems": completed_duplicates,
        "pending_unique_stems": pending_stems,
        "planned_micro_batches": chunk_list(pending_stems, batch_size),
    }
    save_checkpoint(checkpoint_data)

    print(
        f"核對完畢：已完成 {checkpoint_data['verified_completed_files']} / {checkpoint_data['total_manifest_files']} 檔"
        f"（唯一 {len(completed_unique)} / {len(unique_entries)}，同步副本 {len(completed_duplicates)}），"
        f"剩餘待生成唯一角色 {len(pending_stems)} 個，斷點鎖定於批次 {batch_num}: {breakpoint_stem}。"
    )
    print(f"中繼資料與圖檔異常數：{len(anomalies)}")
    if anomalies:
        for item in anomalies:
            print("  [異常]", item)
        return False, checkpoint_data
    print("所有已完成圖檔（PNG）、中繼資料（.txt）與原圖（gen/）皆完整無損毀。")
    return True, checkpoint_data


def record_429(error_msg: str, buffer_seconds: int = 120) -> int:
    """解析 429 錯誤內的重置時間並更新 checkpoint.json 冷卻截止時間"""
    delay_sec = parse_reset_delay_seconds(error_msg, buffer_seconds=buffer_seconds)
    if delay_sec is None:
        delay_sec = 3600 + buffer_seconds
    now = datetime.datetime.now(datetime.timezone.utc).astimezone()
    until_dt = now + datetime.timedelta(seconds=delay_sec)

    cp = load_checkpoint()
    cp["cooldown_until"] = until_dt.isoformat()
    cp["last_429_error"] = error_msg
    cp["updated_at"] = now.isoformat()
    save_checkpoint(cp)
    print(f"已記錄 HTTP 429 冷卻狀態：建議休眠 {delay_sec} 秒（預計恢復時間 {until_dt.isoformat()}）。")
    return delay_sec


def check_cooldown() -> int:
    """檢查目前是否仍在 429 冷卻期間；未到期回傳剩餘秒數與 exit code 2，已到期回傳 exit code 0"""
    cp = load_checkpoint()
    until_str = cp.get("cooldown_until")
    if not until_str:
        print("READY (無冷卻限制紀錄)")
        return 0

    until_dt = datetime.datetime.fromisoformat(until_str)
    if until_dt.tzinfo is None:
        until_dt = until_dt.astimezone()
    now = datetime.datetime.now(datetime.timezone.utc).astimezone()
    remaining = (until_dt - now).total_seconds()
    if remaining > 0:
        print(f"COOLDOWN: 尚餘 {int(remaining)} 秒（冷卻截止 {until_dt.isoformat()}），禁止發出請求。")
        return 2
    print(f"READY: 冷卻時間已於 {until_dt.isoformat()} 屆滿，可恢復小批次生成。")
    return 0


def run_self_test() -> None:
    """執行內建單元測試，驗證 429 重置時間解析、指數退避計算與冷卻機制"""
    assert is_rate_limit_error("HTTP 429 RESOURCE_EXHAUSTED: You have exhausted your capacity")
    assert is_rate_limit_error("Rate limit exceeded")
    assert not is_rate_limit_error("FileNotFoundError: missing ref")

    # 測試 h/m/s 與 Retry-After 解析（含 120 秒緩衝）
    msg1 = "HTTP 429 RESOURCE_EXHAUSTED: Your quota will reset after 3h36m20s."
    expected1 = 3 * 3600 + 36 * 60 + 20 + 120
    assert parse_reset_delay_seconds(msg1) == expected1, f"預期 {expected1}, 實得 {parse_reset_delay_seconds(msg1)}"

    msg2 = "429 Too Many Requests, Retry-After: 90"
    assert parse_reset_delay_seconds(msg2) == 90 + 120

    ctrl = RetryBackoffController(base_delay=3.0, max_delay=120.0, max_retries=3, jitter_range=(0.0, 0.0))
    d0, rl0 = ctrl.compute_delay(0, "Temporary socket timeout")
    d1, rl1 = ctrl.compute_delay(1, "Temporary socket timeout")
    d2, rl2 = ctrl.compute_delay(2, "Temporary socket timeout")
    assert (d0, rl0) == (3.0, False)
    assert (d1, rl1) == (6.0, False)
    assert (d2, rl2) == (12.0, False)

    d429, rl429 = ctrl.compute_delay(0, msg1)
    assert rl429 is True and d429 == float(expected1)

    # 測試 execute_with_backoff 捕捉 429 並依重置時間呼叫 sleep_fn 後重試成功
    sleeps: list[float] = []
    calls = {"n": 0}

    def flaky_fn() -> str:
        calls["n"] += 1
        if calls["n"] == 1:
            raise RuntimeError("HTTP 429 RESOURCE_EXHAUSTED: reset after 1m5s")
        return "OK"

    res = ctrl.execute_with_backoff(flaky_fn, sleep_fn=sleeps.append, sleep_on_429=True)
    assert res == "OK" and calls["n"] == 2 and sleeps == [185.0]
    print("SELF-TEST PASSED: 429 解析、Exponential Backoff 與休眠控制全部通過驗證。")


def main() -> None:
    parser = argparse.ArgumentParser(description="角色圖集斷點核對與 HTTP 429 退避控制器")
    parser.add_argument("--verify-checkpoint", action="store_true", help="全面核對已完成圖檔與中繼資料並寫入斷點")
    parser.add_argument("--breakpoint", default=None, help="斷點角色 stem（例如 shopkeeper_454）")
    parser.add_argument("--batch", type=int, default=5, help="斷點所屬批次編號")
    parser.add_argument("--cooldown-until", default=None, help="指定冷卻截止時間 ISO 字串")
    parser.add_argument("--batch-size", type=int, default=4, help="小批次拆批大小（預設 4）")
    parser.add_argument("--record-429", default=None, help="紀錄 429 錯誤訊息並計算冷卻截止時間")
    parser.add_argument("--check-cooldown", action="store_true", help="檢查目前是否仍在冷卻期")
    parser.add_argument("--pacing-delay", nargs=2, type=float, metavar=("MIN_S", "MAX_S"), help="執行隨機節流休眠")
    parser.add_argument("--self-test", action="store_true", help="執行單元自檢")
    parser.add_argument("--si", action="store_true", help="切換為巨蛇之島 (Serpent Isle) 角色斷點與路徑")
    args = parser.parse_args()

    configure_mode(args.si)

    if args.self_test:
        run_self_test()
        return

    if args.record_429 is not None:
        record_429(args.record_429)
        return

    if args.check_cooldown:
        sys.exit(check_cooldown())

    if args.pacing_delay:
        lo, hi = args.pacing_delay
        delay = random.uniform(min(lo, hi), max(lo, hi))
        print(f"節流延遲休眠 {delay:.2f} 秒...")
        time.sleep(delay)
        return

    if args.verify_checkpoint:
        ok, _ = verify_checkpoint(
            breakpoint_stem=args.breakpoint,
            batch_num=args.batch,
            cooldown_until=args.cooldown_until,
            batch_size=args.batch_size,
        )
        sys.exit(0 if ok else 1)

    parser.print_help()


if __name__ == "__main__":
    main()
