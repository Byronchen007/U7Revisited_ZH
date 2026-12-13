#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
路牌 / 銘牌 / 墓碑（object_sign_0379, object_sign_0820, object_tombstone_0715）
與漏網玩家可見腳本提取／回填工具。

核心特性：
1. 利用 Lua 詞法器精準定位所有招牌／墓碑文字群組，保留原始檔案結構與邏輯分支。
2. 招牌／墓碑陣列由 U7GumpBook::Setup 反向讀取（陣列尾 = 螢幕最上行，陣列頭 = 螢幕最下行），
   且含盧恩簡寫（(->th, )->ee, *->ng, +->ea, ,->st, |->空白）。
   extract 時自動展開並反轉為正常由上到下的閱讀全文，方便準確翻譯；
   apply 時再將中文行陣列自動補齊原長度並反轉塞回原槽位，保證遊戲顯示順序 100% 正確！
3. 同時處理 object_sign_0820.lua 中的一般旁白句。
"""

import argparse
import json
import sys
from pathlib import Path

U7R_ROOT = Path(r"D:\github_games\U7Revisited")
SCRIPTS_SRC_DIR = U7R_ROOT / "Redist" / "Data" / "Scripts"
SCRIPTS_ZH_DIR = U7R_ROOT / "Redist" / "Data" / "Localization" / "zh-TW" / "Scripts"
SIGNS_WORK_DIR = U7R_ROOT / "Tools" / "translation_work" / "signs"

sys.path.insert(0, str(U7R_ROOT / "Tools"))
import lua_dialogue_pipeline as ldp  # 複用既有經實戰驗證的 Lua 詞法器與 escape_lua_string

SIGN_FILES = [
    "object_sign_0379.lua",
    "object_sign_0820.lua",
    "object_tombstone_0715.lua",
]


def expand_runic_line(raw: str) -> str:
    rep = {
        "(": "th",
        ")": "ee",
        "*": "ng",
        "+": "ea",
        ",": "st",
        "|": " ",
    }
    out = "".join(rep.get(c, c) for c in raw)
    return out.strip()


def escape_as_double_quoted(val: str) -> str:
    return ldp.escape_lua_double_quoted(val)


def is_reversed_sign_array(func_name: str) -> bool:
    return func_name in ("open_book", "display_sign", "var_000A_assign")


def extract_signs():
    SIGNS_WORK_DIR.mkdir(parents=True, exist_ok=True)
    summary = []
    for fname in SIGN_FILES:
        src = (SCRIPTS_SRC_DIR / fname).read_text(encoding="utf-8")
        sig_tokens = ldp.tokenize_lua(src)

        entries = []
        i = 0
        n = len(sig_tokens)
        entry_idx = 0
        while i < n:
            tok = sig_tokens[i]
            # 1) open_book(1, { ... }) / display_sign(50, { ... }) / utility_apply_value_action_alt_1023({ ... })
            if tok.kind == "IDENT" and tok.text in ("open_book", "display_sign", "utility_apply_value_action_alt_1023"):
                if i + 1 < n and sig_tokens[i + 1].text == "(":
                    # 找到配對的 ')'
                    depth = 0
                    j = i + 1
                    brace_ranges = []
                    brace_start = -1
                    bdepth = 0
                    while j < n:
                        t = sig_tokens[j]
                        if t.text == "(":
                            depth += 1
                        elif t.text == ")":
                            depth -= 1
                            if depth == 0:
                                break
                        elif t.text == "{":
                            if bdepth == 0:
                                brace_start = j
                            bdepth += 1
                        elif t.text == "}":
                            bdepth -= 1
                            if bdepth == 0 and brace_start != -1:
                                brace_ranges.append((brace_start, j))
                                brace_start = -1
                        j += 1

                    # 取得最頂層的字串清單 {...}
                    if brace_ranges:
                        bs, be = brace_ranges[0]
                        str_tokens = [sig_tokens[k] for k in range(bs + 1, be) if sig_tokens[k].kind == "STRING"]
                        if str_tokens:
                            entry_idx += 1
                            mode = "reversed_sign" if tok.text in ("open_book", "display_sign") else "normal_list"
                            raw_lines = [t.value for t in str_tokens]
                            readable_top_to_bottom = (
                                [expand_runic_line(x) for x in reversed(raw_lines)]
                                if mode == "reversed_sign"
                                else list(raw_lines)
                            )
                            entries.append({
                                "id": f"{fname}#{entry_idx:03d}",
                                "kind": tok.text,
                                "mode": mode,
                                "slot_count": len(str_tokens),
                                "spans": [[t.start, t.end] for t in str_tokens],
                                "raw_lines": raw_lines,
                                "english_reading": " / ".join([s for s in readable_top_to_bottom if s]),
                                "english_lines_top_to_bottom": readable_top_to_bottom,
                                "zh_lines_top_to_bottom": [],
                            })
                    i = j + 1
                    continue

            # 2) var_000A = { ... } 或 var_000A = "..."（僅限 object_sign_0820.lua）
            if tok.kind == "IDENT" and tok.text == "var_000A" and i + 2 < n and sig_tokens[i + 1].text == "=":
                rhs = sig_tokens[i + 2]
                if rhs.text == "{":
                    bdepth = 0
                    k = i + 2
                    while k < n:
                        if sig_tokens[k].text == "{":
                            bdepth += 1
                        elif sig_tokens[k].text == "}":
                            bdepth -= 1
                            if bdepth == 0:
                                break
                        k += 1
                    str_tokens = [sig_tokens[m] for m in range(i + 3, k) if sig_tokens[m].kind == "STRING"]
                    if str_tokens:
                        entry_idx += 1
                        raw_lines = [t.value for t in str_tokens]
                        readable = [expand_runic_line(x) for x in reversed(raw_lines)]
                        entries.append({
                            "id": f"{fname}#{entry_idx:03d}",
                            "kind": "var_000A_table",
                            "mode": "reversed_sign",
                            "slot_count": len(str_tokens),
                            "spans": [[t.start, t.end] for t in str_tokens],
                            "raw_lines": raw_lines,
                            "english_reading": " / ".join([s for s in readable if s]),
                            "english_lines_top_to_bottom": readable,
                            "zh_lines_top_to_bottom": [],
                        })
                    i = k + 1
                    continue
                elif rhs.kind == "STRING" and rhs.value != "":
                    entry_idx += 1
                    readable = [expand_runic_line(rhs.value)]
                    entries.append({
                        "id": f"{fname}#{entry_idx:03d}",
                        "kind": "var_000A_string",
                        "mode": "reversed_sign",
                        "slot_count": 1,
                        "spans": [[rhs.start, rhs.end]],
                        "raw_lines": [rhs.value],
                        "english_reading": readable[0],
                        "english_lines_top_to_bottom": readable,
                        "zh_lines_top_to_bottom": [],
                    })
                    i += 3
                    continue
            i += 1

        # 增量保留已存在的翻譯檔
        out_path = SIGNS_WORK_DIR / f"{fname}.json"
        if out_path.exists():
            old_data = json.loads(out_path.read_text(encoding="utf-8"))
            old_map = {e["id"]: e.get("zh_lines_top_to_bottom", []) for e in old_data}
            for e in entries:
                if e["id"] in old_map and old_map[e["id"]]:
                    e["zh_lines_top_to_bottom"] = old_map[e["id"]]

        out_path.write_text(json.dumps(entries, ensure_ascii=False, indent=2), encoding="utf-8")
        summary.append((fname, len(entries), sum(e["slot_count"] for e in entries)))

    for fname, gcnt, scnt in summary:
        print(f"Extracted {fname}: {gcnt} groups, {scnt} string slots -> {SIGNS_WORK_DIR / (fname + '.json')}")


def apply_signs():
    SCRIPTS_ZH_DIR.mkdir(parents=True, exist_ok=True)
    for fname in SIGN_FILES:
        src = (SCRIPTS_SRC_DIR / fname).read_text(encoding="utf-8")
        data = json.loads((SIGNS_WORK_DIR / f"{fname}.json").read_text(encoding="utf-8"))
        replacements = []
        for entry in data:
            zh_lines = entry.get("zh_lines_top_to_bottom", [])
            slots = entry["slot_count"]
            spans = entry["spans"]
            if not zh_lines:
                raise RuntimeError(f"Missing translation for {entry['id']} ({entry['english_reading']})")

            if len(zh_lines) > slots:
                # 超過原始槽數時，將尾端行合併以免破壞 Lua 陣列槽位數量
                merged = list(zh_lines[: slots - 1])
                merged.append("".join(zh_lines[slots - 1 :]))
                zh_lines = merged

            if entry["mode"] == "reversed_sign":
                # 從上到下的中文行：補空字串至 slots 長，再反轉為由下到上放入原 Lua 陣列
                padded = list(zh_lines) + [""] * (slots - len(zh_lines))
                lua_order = list(reversed(padded))
            else:
                # normal_list：維持原順序
                lua_order = list(zh_lines) + [""] * (slots - len(zh_lines))

            for span, text_val in zip(spans, lua_order):
                replacements.append((span[0], span[1], escape_as_double_quoted(text_val)))

        replacements.sort(key=lambda r: r[0], reverse=True)
        out = src
        for s, e, rep_str in replacements:
            out = out[:s] + rep_str + out[e:]

        out_path = SCRIPTS_ZH_DIR / fname
        out_path.write_text(out, encoding="utf-8")
        print(f"Applied {fname}: {len(replacements)} string slots -> {out_path}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("cmd", choices=["extract", "apply"])
    args = parser.parse_args()
    if args.cmd == "extract":
        extract_signs()
    else:
        apply_signs()
