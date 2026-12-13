# -*- coding: utf-8 -*-
"""
將 296 張原版像素頭像整理打包為 33 張 3x3（960x1152）聯絡圖，
優先將男女主角與核心夥伴排入 sheet_01.png，方便試產驗收。
"""

import argparse
import json
import os
from PIL import Image

REPO_ROOT = r"D:\github_games\U7Revisited"
WORK_DIR = os.path.join(REPO_ROOT, "Tools", "portraits_work")
ORIG_DIR = os.path.join(WORK_DIR, "orig")
MANIFEST_PATH = os.path.join(WORK_DIR, "manifest.json")
SHEETS_IN_DIR = os.path.join(WORK_DIR, "sheets_in")
SHEETS_META_PATH = os.path.join(WORK_DIR, "sheets_meta.json")

CELL_W = 320
CELL_H = 384
COLS = 3
ROWS = 3
SHEET_W = CELL_W * COLS  # 960
SHEET_H = CELL_H * ROWS  # 1152
BG_COLOR = (20, 20, 24, 255)
DIVIDER_COLOR = (0, 0, 0, 255)

# 第一批優先置入核心主角與主要夥伴
PRIORITY_KEYS = [
    (0, 0),
    (0, 1),
    (1, 0),
    (2, 0),
    (3, 0),
    (4, 0),
    (5, 0),
    (6, 0),
    (7, 0),
]

# SI 模式優先排序：sheet_01 (主角/三夥伴/Thoxa/Gwenno/Lord British/Batlin), sheet_02 (主角多膚色與蒙利多要角)
SI_PRIORITY_KEYS = [
    (0, 0),
    (0, 1),
    (1, 0),
    (2, 0),
    (3, 0),
    (211, 0),
    (149, 0),
    (280, 0),
    (301, 0),
    (0, 2),
    (0, 3),
    (0, 4),
    (0, 5),
    (64, 0),
    (69, 0),
    (74, 0),
    (4, 0),
    (13, 0),
]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--si", action="store_true", help="Build Serpent Isle portrait contact sheets")
    args = parser.parse_args()

    work_dir = os.path.join(REPO_ROOT, "Tools", "si_portraits_work") if args.si else WORK_DIR
    orig_dir = os.path.join(work_dir, "orig")
    manifest_path = os.path.join(work_dir, "manifest_si_portraits.json") if args.si else MANIFEST_PATH
    sheets_in_dir = os.path.join(work_dir, "sheets_in")
    sheets_meta_path = os.path.join(work_dir, "sheets_meta_si.json") if args.si else SHEETS_META_PATH
    prio_keys = SI_PRIORITY_KEYS if args.si else PRIORITY_KEYS

    os.makedirs(sheets_in_dir, exist_ok=True)
    with open(manifest_path, "r", encoding="utf-8") as f:
        manifest = json.load(f)

    by_key = {(item["shape"], item["frame"]): item for item in manifest}
    ordered = []
    seen = set()
    for key in prio_keys:
        if key in by_key:
            ordered.append(by_key[key])
            seen.add(key)

    for item in sorted(manifest, key=lambda x: (x["shape"], x["frame"])):
        key = (item["shape"], item["frame"])
        if key not in seen:
            ordered.append(item)
            seen.add(key)

    per_sheet = COLS * ROWS
    sheets_meta = []

    for batch_idx in range(0, len(ordered), per_sheet):
        sheet_num = batch_idx // per_sheet + 1
        chunk = ordered[batch_idx : batch_idx + per_sheet]
        canvas = Image.new("RGBA", (SHEET_W, SHEET_H), DIVIDER_COLOR)

        cells_meta = []
        for idx, item in enumerate(chunk):
            r = idx // COLS
            c = idx % COLS
            cx = c * CELL_W
            cy = r * CELL_H

            cell = Image.new("RGBA", (CELL_W, CELL_H), BG_COLOR)
            orig_path = os.path.join(orig_dir, item["filename"])
            src = Image.open(orig_path).convert("RGBA")

            # 將原版像素以 NEAREST 等比放大填滿約 86% 格內空間
            target_w = CELL_W * 0.86
            target_h = CELL_H * 0.86
            scale = min(target_w / src.width, target_h / src.height)
            new_w = max(1, int(round(src.width * scale)))
            new_h = max(1, int(round(src.height * scale)))
            scaled = src.resize((new_w, new_h), Image.Resampling.NEAREST)

            paste_x = (CELL_W - new_w) // 2
            paste_y = (CELL_H - new_h) // 2
            cell.paste(scaled, (paste_x, paste_y), scaled)

            # 貼至聯絡圖並保留 2px 內側黑線（合起來共 4px 黑分隔線）
            crop_margin = 2
            cropped_cell = cell.crop((crop_margin, crop_margin, CELL_W - crop_margin, CELL_H - crop_margin))
            canvas.paste(cropped_cell, (cx + crop_margin, cy + crop_margin))

            cells_meta.append(
                {
                    "slot": idx + 1,
                    "row": r,
                    "col": c,
                    "shape": item["shape"],
                    "frame": item["frame"],
                    "filename": item["filename"],
                    "role": item["role"],
                }
            )

        sheet_filename = f"sheet_{sheet_num:02d}.png"
        sheet_path = os.path.join(sheets_in_dir, sheet_filename)
        canvas.convert("RGB").save(sheet_path)

        sheets_meta.append(
            {
                "sheet_num": sheet_num,
                "sheet_filename": sheet_filename,
                "count": len(cells_meta),
                "cells": cells_meta,
            }
        )

    with open(sheets_meta_path, "w", encoding="utf-8") as f:
        json.dump(sheets_meta, f, ensure_ascii=False, indent=2)

    print(f"Built {len(sheets_meta)} contact sheets in {sheets_in_dir} (total items: {len(ordered)})")


if __name__ == "__main__":
    main()
