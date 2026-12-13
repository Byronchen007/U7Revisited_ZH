# -*- coding: utf-8 -*-
"""
將 image-generator 產出的 4x4 真人/真實生物全身動作表（Tools/characters_work/gen/<stem>.(png|jpg)）：
1. 切分 16 格，進行四邊外緣 BFS 連通智慧去背 + 邊緣微羽化 + 去溢色（絕不誤傷內部亮色裝備）
2. 統一人物高度縮放並鎖定腳底基線與水平質心對齊
3. 自動以水平鏡像組裝成完整 8 方向標準 WalkSheet（8 列 x 4 欄 = 1024x2048 RGBA PNG）
4. 寫入 Redist/Data/RealisticCharacters/<rel> 與對應的 .txt（walk 4 + logical_cell），同步複製重複檔，
   並進行全自動前景覆蓋率／透明度品質稽核。
"""

import argparse
import glob
import json
import os
import shutil
import sys
from collections import deque
import numpy as np
from PIL import Image

REPO_ROOT = r"D:\github_games\U7Revisited"
WORK_DIR = os.path.join(REPO_ROOT, "Tools", "characters_work")
GEN_DIR = os.path.join(WORK_DIR, "gen")
MANIFEST_PATH = os.path.join(WORK_DIR, "manifest.json")
OUT_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "RealisticCharacters")

CELL_OUT = 256
# 人物實質高度佔比目標（與 export_character_refs.py 中的 / 0.88 完全吻合）
TARGET_FILL_H = 0.88
FOOT_TARGET_Y = CELL_OUT - 1  # bottom_pad = 0，完全貼齊地面線


def find_gen_file(stem: str):
    for ext in [".png", ".jpg", ".jpeg", ".webp"]:
        p = os.path.join(GEN_DIR, stem + ext)
        if os.path.exists(p):
            return p
    return None


def split_4x4_cells(img: Image.Image) -> list[list[Image.Image]]:
    """依圖寬高切分為 4x4 格，並各向內裁除 3% 邊界清除分隔線殘留"""
    w, h = img.size
    cw = w / 4.0
    ch = h / 4.0
    grid = []
    for r in range(4):
        row = []
        for c in range(4):
            x0 = int(round(c * cw))
            y0 = int(round(r * ch))
            x1 = int(round((c + 1) * cw))
            y1 = int(round((r + 1) * ch))
            mx = max(1, int((x1 - x0) * 0.006))
            my = max(1, int((y1 - y0) * 0.006))
            cell = img.crop((x0 + mx, y0 + my, x1 - mx, y1 - my)).convert("RGB")
            row.append(cell)
        grid.append(row)
    return grid


def edge_connected_matting(cell_rgb: Image.Image, color_thresh: float = 38.0) -> Image.Image:
    """從四邊框採樣背景色並執行外緣 BFS 連通洪水去背，保留柔和抗鋸齒過渡且不誤挖內部衣甲"""
    arr = np.array(cell_rgb, dtype=np.float32)
    h, w, _ = arr.shape

    # 取四邊框像素作為背景顏色估計
    border_pixels = np.concatenate(
        [arr[0, :, :], arr[-1, :, :], arr[:, 0, :], arr[:, -1, :]], axis=0
    )
    bg_rgb = np.median(border_pixels, axis=0)
    dist = np.linalg.norm(arr - bg_rgb[None, None, :], axis=2)

    visited = np.zeros((h, w), dtype=bool)
    is_bg = np.zeros((h, w), dtype=bool)
    q = deque()

    # 播種四條外緣中符合寬鬆背景色距的像素
    seed_thresh = color_thresh * 1.15
    for x in range(w):
        for y in (0, h - 1):
            if dist[y, x] < seed_thresh and not visited[y, x]:
                visited[y, x] = True
                is_bg[y, x] = True
                q.append((y, x))
    for y in range(h):
        for x in (0, w - 1):
            if dist[y, x] < seed_thresh and not visited[y, x]:
                visited[y, x] = True
                is_bg[y, x] = True
                q.append((y, x))

    while q:
        cy, cx = q.popleft()
        cur_pix = arr[cy, cx]
        for ny, nx in ((cy - 1, cx), (cy + 1, cx), (cy, cx - 1), (cy, cx + 1)):
            if 0 <= ny < h and 0 <= nx < w and not visited[ny, nx]:
                # 兼顧全域背景距離與局部平滑過渡，可吃掉輕微漸層或柔影但不跨越強輪廓邊界
                if dist[ny, nx] < color_thresh or (
                    dist[ny, nx] < color_thresh * 1.45
                    and np.linalg.norm(arr[ny, nx] - cur_pix) < 16.0
                ):
                    visited[ny, nx] = True
                    is_bg[ny, nx] = True
                    q.append((ny, nx))

    # 清除與外緣不連通的極小獨立雜訊，保留大型封閉背景洞（如兩腿/手臂間隙中背景色相近區）
    # 對兩腿間完全被封閉的純背景三角形補做檢測（僅針對距離 bg_rgb 極近的區域，極為安全）
    very_close_bg = dist < (color_thresh * 0.45)
    # 找出非主體但距離極近且不在人臉/白衣中心的區域先不急於強挖，維持外緣 BFS 最安全以免破圖

    alpha = np.where(is_bg, 0.0, 255.0).astype(np.float32)

    # 對前景外緣緊鄰背景的 1px 過渡帶進行平滑羽化與背景色溢色修正（Despill）
    bg_up = np.pad(is_bg[:-1, :], ((1, 0), (0, 0)), constant_values=True)
    bg_dn = np.pad(is_bg[1:, :], ((0, 1), (0, 0)), constant_values=True)
    bg_lt = np.pad(is_bg[:, :-1], ((0, 0), (1, 0)), constant_values=True)
    bg_rt = np.pad(is_bg[:, 1:], ((0, 0), (0, 1)), constant_values=True)
    fg_border = (~is_bg) & (bg_up | bg_dn | bg_lt | bg_rt)

    # 在邊緣 1px 根據距 bg_rgb 遠近柔和降 alpha 並壓抑背景中性灰光暈
    edge_factor = np.clip((dist - color_thresh * 0.55) / (color_thresh * 0.75), 0.15, 1.0)
    alpha[fg_border] = np.minimum(alpha[fg_border], edge_factor[fg_border] * 255.0)

    # 對極小孤立零星雜點移除（8 鄰域全部為背景的單一孤立點）
    isolated = (~is_bg) & bg_up & bg_dn & bg_lt & bg_rt
    alpha[isolated] = 0.0

    # 進行前景連通分量檢查：清除貼近邊界的細長殘留格線與極小孤立雜點
    fg_mask = alpha >= 16.0
    comp_visited = np.zeros((h, w), dtype=bool)
    components = []
    for sy in range(h):
        for sx in range(w):
            if fg_mask[sy, sx] and not comp_visited[sy, sx]:
                cq = deque([(sy, sx)])
                comp_visited[sy, sx] = True
                pts = []
                min_y = max_y = sy
                min_x = max_x = sx
                while cq:
                    py, px = cq.popleft()
                    pts.append((py, px))
                    if py < min_y: min_y = py
                    if py > max_y: max_y = py
                    if px < min_x: min_x = px
                    if px > max_x: max_x = px
                    for ny, nx in ((py - 1, px), (py + 1, px), (py, px - 1), (py, px + 1)):
                        if 0 <= ny < h and 0 <= nx < w and fg_mask[ny, nx] and not comp_visited[ny, nx]:
                            comp_visited[ny, nx] = True
                            cq.append((ny, nx))
                components.append((len(pts), min_y, max_y, min_x, max_x, pts))

    if components:
        max_area = max(c[0] for c in components)
        for area, min_y, max_y, min_x, max_x, pts in components:
            box_w = max_x - min_x + 1
            box_h = max_y - min_y + 1
            touches_edge = (min_y <= 3 or max_y >= h - 4 or min_x <= 3 or max_x >= w - 4)
            is_thin_line = (touches_edge and (box_w <= 5 or box_h <= 5) and area < max_area * 0.15)
            is_tiny_noise = (area < 25 and area < max_area * 0.01)
            if is_thin_line or is_tiny_noise:
                for py, px in pts:
                    alpha[py, px] = 0.0

    rgba = np.zeros((h, w, 4), dtype=np.uint8)
    rgba[:, :, :3] = np.clip(arr, 0, 255).astype(np.uint8)
    rgba[:, :, 3] = np.clip(alpha, 0, 255).astype(np.uint8)
    # 透明像素 RGB 歸零以免雙線性採樣時滲出灰白邊
    rgba[rgba[:, :, 3] < 8, :3] = 0
    return Image.fromarray(rgba, mode="RGBA")


def trim_and_place(cells_rgba: list[list[Image.Image]]) -> list[list[Image.Image]]:
    """以全套 16 格第 75 百分位身高作為統一基準，縮放至 256x256 並精準鎖定腳底與水平質心"""
    bboxes = []
    heights = []
    for r in range(4):
        row_boxes = []
        for c in range(4):
            arr = np.array(cells_rgba[r][c])
            ys, xs = np.where(arr[:, :, 3] > 24)
            if len(ys) > 0:
                box = (int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1)
                bh = box[3] - box[1]
                bw = box[2] - box[0]
                cx = float(xs.mean()) - box[0]
                row_boxes.append((box, cx))
                heights.append(max(bh, bw * 0.85))
            else:
                row_boxes.append((None, 0.0))
        bboxes.append(row_boxes)

    ref_span = float(np.percentile(heights, 75)) if heights else 180.0
    target_px = CELL_OUT * TARGET_FILL_H
    base_scale = target_px / max(1.0, ref_span)

    out_grid = []
    for r in range(4):
        out_row = []
        for c in range(4):
            src = cells_rgba[r][c]
            box, cx_local = bboxes[r][c]
            canvas = Image.new("RGBA", (CELL_OUT, CELL_OUT), (0, 0, 0, 0))
            if box is not None:
                tight = src.crop(box)
                tw, th = tight.size
                # 若單張寬或高超出 256 安全框則額外微縮以免切到劍尖或斗篷
                scale = min(base_scale, (CELL_OUT - 8) / max(1, tw), (CELL_OUT - 6) / max(1, th))
                nw = max(1, int(round(tw * scale)))
                nh = max(1, int(round(th * scale)))
                scaled = tight.resize((nw, nh), Image.Resampling.LANCZOS)

                scaled_cx = cx_local * scale
                paste_x = int(round((CELL_OUT * 0.5) - scaled_cx))
                paste_x = max(2, min(CELL_OUT - nw - 2, paste_x))
                paste_y = FOOT_TARGET_Y + 1 - nh
                paste_y = max(2, paste_y)
                canvas.paste(scaled, (paste_x, paste_y), scaled)
            out_row.append(canvas)
        out_grid.append(out_row)
    return out_grid


def flip_cell(im: Image.Image) -> Image.Image:
    return im.transpose(Image.Transpose.FLIP_LEFT_RIGHT)


def assemble_8x4_sheet(gen_grid: list[list[Image.Image]]) -> Image.Image:
    """
    從 4x4 生成格（Row0=S正前, Row1=SE右前斜, Row2=E右側/右後, Row3=N背）
    合成標準 LoadSheetGrid 8 列順序：
      Row 0: S   ← Gen 0
      Row 1: SE  ← Gen 1
      Row 2: E   ← Gen 2
      Row 3: NE  ← Gen 3 (鏡像，朝右後)
      Row 4: N   ← Gen 3 (朝左後/正後)
      Row 5: NW  ← Gen 2 鏡像 (朝左後)
      Row 6: W   ← Gen 1 鏡像 (朝左前)
      Row 7: SW  ← Gen 0 鏡像 (朝左前/正前)
    """
    rows_8 = [
        [gen_grid[0][c] for c in range(4)],
        [gen_grid[1][c] for c in range(4)],
        [gen_grid[2][c] for c in range(4)],
        [flip_cell(gen_grid[3][c]) for c in range(4)],
        [gen_grid[3][c] for c in range(4)],
        [flip_cell(gen_grid[2][c]) for c in range(4)],
        [flip_cell(gen_grid[1][c]) for c in range(4)],
        [flip_cell(gen_grid[0][c]) for c in range(4)],
    ]

    sheet = Image.new("RGBA", (CELL_OUT * 4, CELL_OUT * 8), (0, 0, 0, 0))
    for r in range(8):
        for c in range(4):
            sheet.paste(rows_8[r][c], (c * CELL_OUT, r * CELL_OUT))
    return sheet


def audit_sheet_file(png_path: str) -> tuple[bool, list[str]]:
    issues = []
    if not os.path.exists(png_path):
        return False, ["missing png"]
    txt_path = os.path.splitext(png_path)[0] + ".txt"
    if not os.path.exists(txt_path):
        issues.append("missing txt")

    im = Image.open(png_path).convert("RGBA")
    if im.size != (CELL_OUT * 4, CELL_OUT * 8):
        issues.append(f"bad size {im.size}")
        return False, issues

    arr = np.array(im)
    bad_cells = []
    for r in [0, 1, 2, 4]:
        for c in range(4):
            sub = arr[r * CELL_OUT : (r + 1) * CELL_OUT, c * CELL_OUT : (c + 1) * CELL_OUT, :]
            fg_ratio = float((sub[:, :, 3] > 24).mean())
            # 四角應為透明
            corners = [sub[0, 0, 3], sub[0, -1, 3], sub[-1, 0, 3], sub[-1, -1, 3]]
            # 人物覆蓋過小代表去背挖空、過大(>0.74)代表可能沒去背成功
            if fg_ratio < 0.035 or fg_ratio > 0.74:
                bad_cells.append((r, c, f"fg={fg_ratio:.2%}"))
            elif sum(1 for x in corners if x > 32) >= 3:
                bad_cells.append((r, c, f"corners={corners}"))
    if bad_cells:
        issues.append(f"bad_cells={bad_cells[:4]}")
    return len(issues) == 0, issues


def write_outputs(entry: dict, gen_path: str, thresh: float) -> bool:
    raw = Image.open(gen_path)
    raw_grid = split_4x4_cells(raw)
    matted = [[edge_connected_matting(raw_grid[r][c], thresh) for c in range(4)] for r in range(4)]
    aligned = trim_and_place(matted)
    sheet_8x4 = assemble_8x4_sheet(aligned)

    out_png = os.path.join(OUT_DIR, entry["rel"].replace("/", os.sep))
    os.makedirs(os.path.dirname(out_png), exist_ok=True)
    sheet_8x4.save(out_png, format="PNG")

    out_txt = os.path.splitext(out_png)[0] + ".txt"
    with open(out_txt, "w", encoding="utf-8") as f:
        f.write("walk 4\n")
        f.write(f"logical_cell {entry['logical_cell']}\n")

    ok, issues = audit_sheet_file(out_png)
    status = "PASS" if ok else f"FAIL {issues}"
    print(f"[{entry['stem']}] -> {entry['rel']} (logical_cell={entry['logical_cell']}): {status}")
    return ok


def sync_duplicates(manifest: list[dict]):
    """同步完全重覆的角色檔案到對應副本"""
    for entry in manifest:
        dup_of = entry.get("duplicate_of")
        if not dup_of:
            continue
        src_png = os.path.join(OUT_DIR, dup_of.replace("/", os.sep))
        src_txt = os.path.splitext(src_png)[0] + ".txt"
        if not os.path.exists(src_png):
            continue
        dst_png = os.path.join(OUT_DIR, entry["rel"].replace("/", os.sep))
        dst_txt = os.path.splitext(dst_png)[0] + ".txt"
        os.makedirs(os.path.dirname(dst_png), exist_ok=True)
        shutil.copy2(src_png, dst_png)
        if os.path.exists(src_txt):
            shutil.copy2(src_txt, dst_txt)
        print(f"Synced duplicate {entry['rel']} <- {dup_of}")


def verify_all(manifest: list[dict]):
    bad = []
    for entry in manifest:
        out_png = os.path.join(OUT_DIR, entry["rel"].replace("/", os.sep))
        ok, issues = audit_sheet_file(out_png)
        if not ok:
            bad.append((entry["rel"], issues))
    print(f"Verified {len(manifest)} expected character WalkSheets in {OUT_DIR}.")
    if bad:
        print(f"FAILED ({len(bad)} items):")
        for item in bad[:30]:
            print(" ", item)
        sys.exit(1)
    print("SUCCESS: 100% of character WalkSheets present and passed all quality checks.")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", nargs="*", help="Only process specified stems")
    parser.add_argument("--thresh", type=float, default=38.0, help="Background color threshold")
    parser.add_argument("--verify-all", action="store_true", help="Verify all outputs")
    parser.add_argument("--si", action="store_true", help="Process Serpent Isle (SI) character sheets")
    args = parser.parse_args()

    if args.si:
        global WORK_DIR, GEN_DIR, MANIFEST_PATH, OUT_DIR
        WORK_DIR = os.path.join(REPO_ROOT, "Tools", "si_characters_work")
        GEN_DIR = os.path.join(WORK_DIR, "gen")
        MANIFEST_PATH = os.path.join(WORK_DIR, "manifest_si.json")
        OUT_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "RealisticCharacters_SI")

    with open(MANIFEST_PATH, "r", encoding="utf-8") as f:
        manifest = json.load(f)

    if args.verify_all:
        sync_duplicates(manifest)
        verify_all(manifest)
        return

    all_ok = True
    processed = 0
    for entry in manifest:
        if entry.get("duplicate_of"):
            continue
        if args.only and entry["stem"] not in args.only:
            continue
        gen_path = find_gen_file(entry["stem"])
        if not gen_path:
            continue
        ok = write_outputs(entry, gen_path, args.thresh)
        processed += 1
        if not ok:
            all_ok = False

    sync_duplicates(manifest)
    print(f"Processed {processed} character sheets.")
    if not all_ok:
        sys.exit(2)


if __name__ == "__main__":
    main()
