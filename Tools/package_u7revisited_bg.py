#!/usr/bin/env python3
"""將 U7Revisited（黑月之門 BG 繁體中文高清版）打包為獨立可攜免安裝資料夾與單一 ZIP 壓縮包。"""

import hashlib
import os
import re
import shutil
import struct
import sys
import zipfile
from pathlib import Path
from typing import List, Tuple

REPO_ROOT = Path(r"d:\github_games\U7Revisited")
REDIST_DIR = REPO_ROOT / "Redist"
RELEASE_ROOT = REPO_ROOT / "Release"
PACKAGE_NAME = "U7Revisited_BG_zhTW_Portable"
STAGE_DIR = RELEASE_ROOT / PACKAGE_NAME
ZIP_PATH = RELEASE_ROOT / f"{PACKAGE_NAME}.zip"

# 需附帶於獨立資料夾根目錄的 64-bit MSVC Runtime DLLs
SYS32_DIR = Path(r"C:\Windows\System32")
MSVC_DLLS = ["msvcp140.dll", "vcruntime140.dll", "vcruntime140_1.dll"]

# BG 執行所需頂層資產目錄（Images 會另行過濾 SI 專用檔）
TOP_ASSET_DIRS = ["Audio", "GUI", "Models", "Images"]

# Data/ 下僅屬於黑月之門（BG）與共用渲染的子目錄（嚴格排除 SI_* 與 _SI）
DATA_SUBDIRS = [
    "Constellations",
    "Fonts",
    "Localization",
    "Paperdolls",
    "Portraits",
    "RealisticCharacters",
    "RealisticMaterials",
    "Scripts",
    "Shaders",
    "U7",
]

# Data/ 根目錄下必需之設定與靜態資料檔（排除 si_engine.cfg, ghost.cfg, usecode.dis）
DATA_FILES = [
    "engine.cfg",
    "equip_slots.json",
    "object_walkability.csv",
    "roofimages.csv",
    "shapetable.dat",
    "spells.json",
    "terrain_walkable.csv",
    "version.txt",
]

SI_FILENAME_RE = re.compile(r"(^si_|_si\.|_si_)", re.IGNORECASE)


def is_pe_x64(path: Path) -> bool:
    """檢查 DLL / EXE 之 PE 檔頭 Machine 欄位是否為 AMD64 (0x8664)。"""
    with path.open("rb") as f:
        dos = f.read(64)
        if len(dos) < 64 or dos[:2] != b"MZ":
            return False
        pe_off = struct.unpack_from("<I", dos, 0x3C)[0]
        f.seek(pe_off)
        pe_hdr = f.read(6)
        if len(pe_hdr) < 6 or pe_hdr[:4] != b"PE\x00\x00":
            return False
        machine = struct.unpack_from("<H", pe_hdr, 4)[0]
        return machine == 0x8664


def copy_dir_filtered(src_dir: Path, dst_dir: Path, skip_si_names: bool = False) -> Tuple[int, int]:
    """遞迴複製目錄並回傳 (檔案數量, 總位元組數)。"""
    file_count = 0
    total_bytes = 0
    for root, dirs, files in os.walk(src_dir):
        rel = Path(root).relative_to(src_dir)
        target_root = dst_dir / rel
        target_root.mkdir(parents=True, exist_ok=True)
        for fn in files:
            if skip_si_names and SI_FILENAME_RE.search(fn):
                continue
            src_file = Path(root) / fn
            dst_file = target_root / fn
            shutil.copy2(src_file, dst_file)
            file_count += 1
            total_bytes += src_file.stat().st_size
    return file_count, total_bytes


def write_launcher_and_readme(stage_dir: Path) -> None:
    """產生一鍵啟動批次檔與繁體中文說明文件。"""
    bat_content = (
        "@echo off\r\n"
        "cd /d \"%~dp0\"\r\n"
        "start \"\" \"U7Revisited.exe\"\r\n"
    )
    (stage_dir / "Play_U7Revisited.bat").write_bytes(bat_content.encode("ascii"))

    readme_content = """====================================================================
  Ultima VII: The Black Gate (U7Revisited 繁體中文高清獨立可攜版)
====================================================================

【快速啟動方式】
1. 本資料夾為完全免安裝可攜版本，內附遊戲所需全部資產與 x64 運行庫。
2. 直接雙擊「Play_U7Revisited.bat」或「U7Revisited.exe」即可開始遊戲。
   （若從捷徑啟動，請確保「開始位置」指向本資料夾，或一律透過
    Play_U7Revisited.bat 啟動以鎖定正確工作目錄。）

【本獨立版收錄內容】
- 遊戲主程式：U7Revisited.exe（Windows 64-bit，僅包含黑月之門 BG，
  已排除巨蛇之島專屬素材與開發測試檔案）。
- 繁體中文介面與對話：收錄 zh-TW 介面、物品名詞與 603 支中文化 Lua 腳本。
- 原版圖框高清真人頭像（Data\\Portraits）：全部 296 張依原版 FACES.VGA
  裝飾外框（石柱、樹藤、鐘乳石、金框等）6 倍銳利合框。
- 原版外框高清真人紙牌（Data\\Paperdolls）：全部 11 位主角／夥伴維持
  原版外框、裝備格引導線與高清全身真人立繪。
- 高清 3D 角色與寫實材質：收錄 200 張寫實人物模型與寫實材質紋理。

【自訂設定與存檔位置】
- 設定檔：請用純文字編輯器開啟「Data\\engine.cfg」調整：
  * h_res / v_res          ：視窗或全螢幕解析度（預設 1920 x 1080）
  * full_screen            ：0 = 視窗模式，1 = 全螢幕
  * language               ：zh-TW（繁體中文）或 en（英文）
  * realistic_portraits    ：1 = 啟用高清真人頭像與紙牌，0 = 原版像素
  * realistic_3d_materials ：1 = 啟用寫實 PBR 材質，0 = 原版材質
  * realistic_3d_characters：1 = 啟用 3D 寫實人物，0 = 原版紙片人
- 存檔目錄：遊戲進度預設儲存於「Saves\\」資料夾內，搬移整份資料夾
  即可同步攜帶所有存檔。
"""
    (stage_dir / "README_zh-TW.txt").write_text(readme_content, encoding="utf-8")


def build_zip(stage_dir: Path, zip_path: Path) -> Tuple[int, str]:
    """將獨立可攜資料夾壓縮為單一 ZIP（頂層保留資料夾名稱），回傳 (壓縮檔內項目數, SHA256)。"""
    count = 0
    with zipfile.ZipFile(
        zip_path,
        mode="w",
        compression=zipfile.ZIP_DEFLATED,
        compresslevel=6,
        allowZip64=True,
    ) as zf:
        # 先寫入頂層目錄與空白 Saves 目錄紀錄，確保空白目錄亦保留於 ZIP 中
        for root, dirs, files in os.walk(stage_dir):
            root_path = Path(root)
            rel_root = root_path.relative_to(stage_dir.parent)
            if not files and not dirs:
                zinfo = zipfile.ZipInfo(rel_root.as_posix().rstrip("/") + "/")
                zf.writestr(zinfo, b"")
                count += 1
            for fn in sorted(files):
                fp = root_path / fn
                arcname = (rel_root / fn).as_posix()
                zf.write(fp, arcname=arcname)
                count += 1

    # 測試 ZIP 完整性
    with zipfile.ZipFile(zip_path, mode="r") as zf:
        bad = zf.testzip()
        if bad is not None:
            raise RuntimeError(f"ZIP 壓縮檢查發現損壞檔案: {bad}")

    sha256 = hashlib.sha256()
    with zip_path.open("rb") as f:
        while True:
            chunk = f.read(1024 * 1024)
            if not chunk:
                break
            sha256.update(chunk)
    return count, sha256.hexdigest().upper()


def package_bg() -> int:
    """執行完整打包流程。"""
    exe_src = REDIST_DIR / "U7Revisited.exe"
    if not exe_src.exists():
        raise FileNotFoundError(f"找不到主執行檔：{exe_src}")
    if not is_pe_x64(exe_src):
        raise RuntimeError(f"主執行檔非 64-bit PE：{exe_src}")

    RELEASE_ROOT.mkdir(parents=True, exist_ok=True)
    if STAGE_DIR.exists():
        shutil.rmtree(STAGE_DIR)
    if ZIP_PATH.exists():
        ZIP_PATH.unlink()
    STAGE_DIR.mkdir(parents=True, exist_ok=True)

    total_files = 0
    total_bytes = 0

    # 1. 複製主執行檔
    shutil.copy2(exe_src, STAGE_DIR / "U7Revisited.exe")
    total_files += 1
    total_bytes += exe_src.stat().st_size

    # 2. 複製與驗證 64-bit MSVC Runtime DLLs
    for dll in MSVC_DLLS:
        dll_src = SYS32_DIR / dll
        if not dll_src.exists():
            raise FileNotFoundError(f"缺少系統運行庫：{dll_src}")
        if not is_pe_x64(dll_src):
            raise RuntimeError(f"運行庫非 64-bit：{dll_src}")
        shutil.copy2(dll_src, STAGE_DIR / dll)
        total_files += 1
        total_bytes += dll_src.stat().st_size

    # 3. 複製頂層資產目錄
    for d in TOP_ASSET_DIRS:
        src_d = REDIST_DIR / d
        if not src_d.is_dir():
            raise FileNotFoundError(f"缺少必要目錄：{src_d}")
        fc, tb = copy_dir_filtered(src_d, STAGE_DIR / d, skip_si_names=(d == "Images"))
        total_files += fc
        total_bytes += tb

    # 4. 複製 Data/ 下 BG 與共用子目錄及檔案
    data_dst = STAGE_DIR / "Data"
    data_dst.mkdir(parents=True, exist_ok=True)
    for sd in DATA_SUBDIRS:
        src_sd = REDIST_DIR / "Data" / sd
        if not src_sd.is_dir():
            raise FileNotFoundError(f"缺少必要 Data 子目錄：{src_sd}")
        fc, tb = copy_dir_filtered(src_sd, data_dst / sd)
        total_files += fc
        total_bytes += tb

    for df in DATA_FILES:
        src_df = REDIST_DIR / "Data" / df
        if not src_df.is_file():
            raise FileNotFoundError(f"缺少必要 Data 檔案：{src_df}")
        shutil.copy2(src_df, data_dst / df)
        total_files += 1
        total_bytes += src_df.stat().st_size

    # 5. 建立空白 Saves 目錄與啟動/說明檔
    (STAGE_DIR / "Saves").mkdir(parents=True, exist_ok=True)
    write_launcher_and_readme(STAGE_DIR)
    total_files += 2
    total_bytes += (STAGE_DIR / "Play_U7Revisited.bat").stat().st_size
    total_bytes += (STAGE_DIR / "README_zh-TW.txt").stat().st_size

    # 6. 建立單一 ZIP 壓縮包並驗證
    zip_entries, zip_sha256 = build_zip(STAGE_DIR, ZIP_PATH)
    zip_size = ZIP_PATH.stat().st_size

    print(f"Stage dir : {STAGE_DIR}")
    print(f"Total files: {total_files} ({total_bytes / (1024 * 1024):.2f} MB uncompressed)")
    print(f"ZIP archive: {ZIP_PATH} ({zip_size / (1024 * 1024):.2f} MB, entries={zip_entries})")
    print(f"ZIP SHA-256: {zip_sha256}")
    return 0


if __name__ == "__main__":
    sys.exit(package_bg())
