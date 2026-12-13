# -*- coding: utf-8 -*-
"""
將 image-generator 產出的 3x3 九宮格真人頭像聯絡圖（sheets_out/sheet_XX.png）
智慧偵測格線、安全裁切並套用柔和圓角透明遮罩，輸出至 Redist/Data/Portraits/face_<s>_<f>.png。
"""

import argparse
import json
import os
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

REPO_ROOT = r"D:\github_games\U7Revisited"
WORK_DIR = os.path.join(REPO_ROOT, "Tools", "portraits_work")
SHEETS_META_PATH = os.path.join(WORK_DIR, "sheets_meta.json")
SHEETS_OUT_DIR = os.path.join(WORK_DIR, "sheets_out")
PORTRAITS_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "Portraits")

OUT_W = 256
OUT_H = 304
CORNER_RADIUS = 26
EDGE_INSET = 3
FEATHER_RADIUS = 1.8


def build_rounded_alpha_mask(width: int, height: int) -> Image.Image:
    """以 4x 超取樣建立圓角抗鋸齒透明遮罩並做輕微羽化，使邊緣融入透明對話框"""
    ss = 4
    big = Image.new("L", (width * ss, height * ss), 0)
    draw = ImageDraw.Draw(big)
    inset = EDGE_INSET * ss
    draw.rounded_rectangle(
        [inset, inset, width * ss - inset - 1, height * ss - inset - 1],
        radius=CORNER_RADIUS * ss,
        fill=255,
    )
    mask = big.resize((width, height), Image.Resampling.LANCZOS)
    mask = mask.filter(ImageFilter.GaussianBlur(radius=FEATHER_RADIUS))
    # 確保正四角完全透明、中央區域保持 255 不透明
    arr = np.array(mask, dtype=np.uint8)
    arr[0:4, 0:4] = 0
    arr[0:4, -4:] = 0
    arr[-4:, 0:4] = 0
    arr[-4:, -4:] = 0
    return Image.fromarray(arr, mode="L")


MASK_CACHE = build_rounded_alpha_mask(OUT_W, OUT_H)


def find_grid_cuts(img_rgb: np.ndarray):
    """在理論 1/3 與 2/3 分隔線附近 ±4% 尋找最暗行／列作為實際格線"""
    h, w, _ = img_rgb.shape
    luma = img_rgb.mean(axis=2)

    def best_cut(profile: np.ndarray, nominal: int, radius: int) -> int:
        lo = max(1, nominal - radius)
        hi = min(len(profile) - 1, nominal + radius)
        sub = profile[lo:hi]
        best_idx = int(np.argmin(sub)) + lo
        # 只有在比周圍均值明顯暗時才採用偏移，否則維持幾何均分
        if sub.min() < np.median(profile) * 0.72:
            return best_idx
        return nominal

    col_profile = luma.mean(axis=0)
    row_profile = luma.mean(axis=1)
    rx = max(4, int(w * 0.04))
    ry = max(4, int(h * 0.04))

    xs = [0, best_cut(col_profile, w // 3, rx), best_cut(col_profile, (2 * w) // 3, rx), w]
    ys = [0, best_cut(row_profile, h // 3, ry), best_cut(row_profile, (2 * h) // 3, ry), h]
    return xs, ys


def process_cell(cell_img: Image.Image) -> Image.Image:
    """向內裁切 4% 去除格線滲色，並按目標比例偏上置中縮放至 256x304 且套用柔和圓角"""
    cw, ch = cell_img.size
    mx = max(2, int(cw * 0.04))
    my = max(2, int(ch * 0.04))
    inner = cell_img.crop((mx, my, cw - mx, ch - my))

    iw, ih = inner.size
    src_aspect = iw / ih
    dst_aspect = OUT_W / OUT_H

    if src_aspect > dst_aspect:
        crop_w = int(round(ih * dst_aspect))
        left = max(0, (iw - crop_w) // 2)
        cropped = inner.crop((left, 0, left + crop_w, ih))
    elif src_aspect < dst_aspect:
        crop_h = int(round(iw / dst_aspect))
        top = max(0, int(round((ih - crop_h) * 0.35)))
        cropped = inner.crop((0, top, iw, min(ih, top + crop_h)))
    else:
        cropped = inner

    resized = cropped.convert("RGBA").resize((OUT_W, OUT_H), Image.Resampling.LANCZOS)
    resized.putalpha(MASK_CACHE)
    return resized


def is_blank_original(fname: str) -> bool:
    """檢查原始匯出圖檔是否為 1x1 或全透明空佔位圖"""
    orig_path = os.path.join(WORK_DIR, "orig", fname)
    if not os.path.exists(orig_path):
        return False
    orig_img = Image.open(orig_path).convert("RGBA")
    if orig_img.size == (1, 1):
        return True
    arr = np.array(orig_img)
    return int(arr[:, :, 3].max()) == 0


def audit_portrait(path: str):
    """回傳 (是否合格, 問題清單)"""
    issues = []
    if not os.path.exists(path):
        return False, ["missing"]
    img = Image.open(path).convert("RGBA")
    if img.size != (OUT_W, OUT_H):
        issues.append(f"bad_size={img.size}")
    arr = np.array(img)
    if is_blank_original(os.path.basename(path)):
        if int(arr[:, :, 3].max()) > 0:
            issues.append("non_transparent_blank")
        return len(issues) == 0, issues
    rgb_std = float(arr[:, :, :3].std())
    if rgb_std < 12.0:
        issues.append(f"low_std={rgb_std:.2f}")
    # 四角須透明
    corners = [arr[0, 0, 3], arr[0, -1, 3], arr[-1, 0, 3], arr[-1, -1, 3]]
    if any(c > 0 for c in corners):
        issues.append(f"opaque_corner={corners}")
    # 中央須不透明
    center_alpha = int(arr[OUT_H // 2, OUT_W // 2, 3])
    if center_alpha < 240:
        issues.append(f"transparent_center={center_alpha}")
    return len(issues) == 0, issues


def slice_sheets(only_list):
    os.makedirs(PORTRAITS_DIR, exist_ok=True)
    with open(SHEETS_META_PATH, "r", encoding="utf-8") as f:
        sheets_meta = json.load(f)

    processed = 0
    failed = []

    for meta in sheets_meta:
        snum = meta["sheet_num"]
        if only_list and snum not in only_list:
            continue

        sheet_path = os.path.join(SHEETS_OUT_DIR, meta["sheet_filename"])
        if not os.path.exists(sheet_path):
            print(f"[SKIP] Missing generated sheet: {sheet_path}")
            continue

        sheet_img = Image.open(sheet_path).convert("RGB")
        xs, ys = find_grid_cuts(np.array(sheet_img))

        for cell in meta["cells"]:
            if is_blank_original(cell["filename"]):
                # 原始為空佔位圖時輸出全透明畫布，避免渲染出黑色橢圓
                out_img = Image.new("RGBA", (OUT_W, OUT_H), (0, 0, 0, 0))
            else:
                r = cell["row"]
                c = cell["col"]
                crop_box = (xs[c], ys[r], xs[c + 1], ys[r + 1])
                cell_img = sheet_img.crop(crop_box)
                out_img = process_cell(cell_img)

            out_path = os.path.join(PORTRAITS_DIR, cell["filename"])
            out_img.save(out_path, format="PNG")
            processed += 1

            ok, issues = audit_portrait(out_path)
            if not ok:
                failed.append((meta["sheet_filename"], cell["filename"], issues))

    print(f"Sliced {processed} portraits into {PORTRAITS_DIR}.")
    if failed:
        print("QUALITY ISSUES DETECTED:")
        for item in failed:
            print(" ", item)
        return False
    else:
        print("All sliced portraits passed quality checks.")
        return True


def verify_all():
    with open(SHEETS_META_PATH, "r", encoding="utf-8") as f:
        sheets_meta = json.load(f)

    expected = []
    for meta in sheets_meta:
        for cell in meta["cells"]:
            expected.append((meta["sheet_filename"], cell["filename"]))

    bad = []
    for sheet_name, fname in expected:
        p = os.path.join(PORTRAITS_DIR, fname)
        ok, issues = audit_portrait(p)
        if not ok:
            bad.append((sheet_name, fname, issues))

    print(f"Verified {len(expected)} expected portraits in {PORTRAITS_DIR}.")
    if bad:
        print(f"FAILED ({len(bad)} items):")
        for b in bad:
            print(" ", b)
        sys.exit(1)
    else:
        print("SUCCESS: 100% of portraits present and passed all audits.")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", type=int, nargs="*", help="Only slice specified sheet numbers (e.g. 1 2 3)")
    parser.add_argument("--verify-all", action="store_true", help="Verify all output portraits")
    parser.add_argument("--si", action="store_true", help="Process Serpent Isle portraits in Tools/si_portraits_work")
    args = parser.parse_args()

    if args.si:
        global WORK_DIR, SHEETS_META_PATH, SHEETS_OUT_DIR, PORTRAITS_DIR
        WORK_DIR = os.path.join(REPO_ROOT, "Tools", "si_portraits_work")
        SHEETS_META_PATH = os.path.join(WORK_DIR, "sheets_meta_si.json")
        SHEETS_OUT_DIR = os.path.join(WORK_DIR, "sheets_out")
        PORTRAITS_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "Portraits_SI")

    if args.verify_all:
        verify_all()
        return

    ok = slice_sheets(args.only)
    if not ok:
        sys.exit(2)


if __name__ == "__main__":
    main()
