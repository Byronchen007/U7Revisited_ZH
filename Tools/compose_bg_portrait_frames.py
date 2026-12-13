#!/usr/bin/env python3
"""自動提取 Ultima VII: Black Gate 原版 296 張 FACES.VGA 圖框，並將 6x 銳利外框與高清真人頭像合框輸出。"""

import collections
import os
import re
import shutil
import sys
from collections import deque
from typing import Dict, List, Optional, Tuple

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

REPO_ROOT = r"d:\github_games\U7Revisited"
ORIG_DIR = os.path.join(REPO_ROOT, "Tools", "portraits_work", "orig")
RAW_HD_DIR = os.path.join(REPO_ROOT, "Tools", "portraits_work", "hd_raw_bg")
OUT_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "Portraits")
SCRATCH_DIR = r"C:\Users\byron\.gemini\antigravity\brain\238469c4-4dc8-46a1-9b31-0f81ba8c5cab\scratch"

SCALE = 6
FACE_RE = re.compile(r"^face_(\d+)_(\d+)\.png$", re.IGNORECASE)

# 8 張僅在尺寸/位移差 0~1px 的已知同款圖框映射：(檔名, 目標模板範例檔名, (dx_in_tmpl, dy_in_tmpl))
NEAR_MATCH_MAP: Dict[str, Tuple[str, int, int]] = {
    "face_128_0.png": ("face_15_0.png", 0, -1),   # 洞窟鐘乳石框
    "face_220_0.png": ("face_15_0.png", 0, 0),    # 洞窟鐘乳石框
    "face_166_0.png": ("face_167_0.png", 0, 0),   # 翼獸石柱窗框
    "face_172_0.png": ("face_167_0.png", 1, 0),   # 翼獸石柱窗框
    "face_116_0.png": ("face_1_0.png", -1, 0),    # 樹藤木框
    "face_256_0.png": ("face_1_0.png", 0, 0),     # 樹藤木框
    "face_258_0.png": ("face_5_0.png", 0, 0),     # 寶石馬賽克方框
}

# 18 張無外部裝飾框之橢圓素底肖像
OVAL_FRAMELESS = {
    "face_118_0.png", "face_150_0.png", "face_152_0.png", "face_153_0.png",
    "face_155_0.png", "face_156_0.png", "face_157_0.png", "face_158_0.png",
    "face_159_0.png", "face_160_0.png", "face_161_0.png", "face_162_0.png",
    "face_163_0.png", "face_164_0.png", "face_165_0.png",
    "face_248_0.png", "face_249_0.png", "face_250_0.png",
}


def ensure_backup() -> None:
    """確保所有 296 張無框高清原檔皆已完整備份至 hd_raw_bg。"""
    os.makedirs(RAW_HD_DIR, exist_ok=True)
    src_files = sorted([f for f in os.listdir(OUT_DIR) if FACE_RE.match(f)])
    for fn in src_files:
        dst = os.path.join(RAW_HD_DIR, fn)
        if not os.path.exists(dst):
            shutil.copy2(os.path.join(OUT_DIR, fn), dst)


def largest_cc_and_fill_holes(mask: np.ndarray) -> np.ndarray:
    """對布林遮罩取最大 4-連通分量並填平內部封閉空洞（無外部依賴）。"""
    h, w = mask.shape
    visited = np.zeros((h, w), dtype=bool)
    best_comp: List[Tuple[int, int]] = []

    for sy in range(h):
        for sx in range(w):
            if mask[sy, sx] and not visited[sy, sx]:
                comp: List[Tuple[int, int]] = []
                q = deque([(sy, sx)])
                visited[sy, sx] = True
                while q:
                    cy, cx = q.popleft()
                    comp.append((cy, cx))
                    for dy, dx in ((-1, 0), (1, 0), (0, -1), (0, 1)):
                        ny, nx = cy + dy, cx + dx
                        if 0 <= ny < h and 0 <= nx < w and mask[ny, nx] and not visited[ny, nx]:
                            visited[ny, nx] = True
                            q.append((ny, nx))
                if len(comp) > len(best_comp):
                    best_comp = comp

    clean = np.zeros((h, w), dtype=bool)
    for cy, cx in best_comp:
        clean[cy, cx] = True

    # 從四邊對 ~clean 做 BFS，所有到不了的區域即為內部封閉小孔，全部填為 True
    ext = np.zeros((h, w), dtype=bool)
    q = deque()
    for x in range(w):
        for y in (0, h - 1):
            if not clean[y, x] and not ext[y, x]:
                ext[y, x] = True
                q.append((y, x))
    for y in range(h):
        for x in (0, w - 1):
            if not clean[y, x] and not ext[y, x]:
                ext[y, x] = True
                q.append((y, x))
    while q:
        cy, cx = q.popleft()
        for dy, dx in ((-1, 0), (1, 0), (0, -1), (0, 1)):
            ny, nx = cy + dy, cx + dx
            if 0 <= ny < h and 0 <= nx < w and (not clean[ny, nx]) and (not ext[ny, nx]):
                ext[ny, nx] = True
                q.append((ny, nx))

    filled = ~ext
    return filled


def external_transparent_mask(alpha_mode: np.ndarray) -> np.ndarray:
    """從四邊找出所有與邊界相連的 alpha==0 外圍透明區。"""
    h, w = alpha_mode.shape
    is_trans = alpha_mode == 0
    ext = np.zeros((h, w), dtype=bool)
    q = deque()
    for x in range(w):
        for y in (0, h - 1):
            if is_trans[y, x] and not ext[y, x]:
                ext[y, x] = True
                q.append((y, x))
    for y in range(h):
        for x in (0, w - 1):
            if is_trans[y, x] and not ext[y, x]:
                ext[y, x] = True
                q.append((y, x))
    while q:
        cy, cx = q.popleft()
        for dy, dx in ((-1, 0), (1, 0), (0, -1), (0, 1)):
            ny, nx = cy + dy, cx + dx
            if 0 <= ny < h and 0 <= nx < w and is_trans[ny, nx] and not ext[ny, nx]:
                ext[ny, nx] = True
                q.append((ny, nx))
    return ext


def build_cluster_templates(orig_imgs: Dict[str, np.ndarray]) -> Tuple[Dict[str, Tuple[np.ndarray, np.ndarray]], List[Tuple[str, np.ndarray, np.ndarray]]]:
    """對全部 296 張原版頭像聚類並提取 18 組標準模板（frame_rgba, hole_mask）。"""
    by_size = collections.defaultdict(list)
    for fn, arr in orig_imgs.items():
        by_size[(arr.shape[1], arr.shape[0])].append(fn)

    clusters: List[Tuple[Tuple[int, int], List[str]]] = []
    for sz, flist in sorted(by_size.items(), key=lambda kv: -len(kv[1])):
        w, h = sz
        ring = np.zeros((h, w), dtype=bool)
        ring[:4, :] = True
        ring[-4:, :] = True
        ring[:, :4] = True
        ring[:, -4:] = True
        sub_clusters: List[List[str]] = []
        for fn in flist:
            a = orig_imgs[fn]
            placed = False
            for c in sub_clusters:
                ref = orig_imgs[c[0]]
                if np.all(a[ring] == ref[ring], axis=-1).mean() >= 0.72:
                    c.append(fn)
                    placed = True
                    break
            if not placed:
                sub_clusters.append([fn])
        for c in sub_clusters:
            clusters.append((sz, c))

    clusters.sort(key=lambda x: -len(x[1]))

    file_to_template: Dict[str, Tuple[np.ndarray, np.ndarray]] = {}
    exemplar_to_template: Dict[str, Tuple[np.ndarray, np.ndarray]] = {}
    template_gallery: List[Tuple[str, np.ndarray, np.ndarray]] = []

    for sz, members in clusters:
        # 排除 face_148_0 + face_284_0（同臉複製導致全圖眾數一致）及單張聚類
        if len(members) < 2 or set(members) == {"face_148_0.png", "face_284_0.png"}:
            continue

        stack = np.stack([orig_imgs[fn] for fn in members], axis=0)
        N, H, W, _ = stack.shape
        thresh = 0.65 if N <= 4 else 0.75

        frame_rgba = np.zeros((H, W, 4), dtype=np.uint8)
        is_const = np.zeros((H, W), dtype=bool)
        mode_alpha = np.zeros((H, W), dtype=np.uint8)

        for y in range(H):
            for x in range(W):
                vals = stack[:, y, x, :]
                uniq, counts = np.unique(vals, axis=0, return_counts=True)
                best = int(np.argmax(counts))
                mode_alpha[y, x] = uniq[best, 3]
                if (counts[best] / float(N)) >= thresh:
                    is_const[y, x] = True
                    frame_rgba[y, x] = uniq[best]

        ext_trans = external_transparent_mask(mode_alpha)
        hole_cand = (~is_const) & (~ext_trans)
        # 避免最外圍 1px 邊界誤入孔洞（只針對寬度或高度全圖一致的外圍框保留外圍保護）
        hole_mask = largest_cc_and_fill_holes(hole_cand)

        # 建立最終乾淨 1x 圖框層（凡在 hole_mask 內的一律設為透明；外圍框保留 mode 像素）
        clean_frame = frame_rgba.copy()
        for y in range(H):
            for x in range(W):
                if hole_mask[y, x]:
                    clean_frame[y, x] = [0, 0, 0, 0]
                elif not is_const[y, x]:
                    # 偶爾非洞區孤立雜點，回退眾數值
                    vals = stack[:, y, x, :]
                    uniq, counts = np.unique(vals, axis=0, return_counts=True)
                    clean_frame[y, x] = uniq[int(np.argmax(counts))]

        for fn in members:
            file_to_template[fn] = (clean_frame, hole_mask)
        exemplar_to_template[members[0]] = (clean_frame, hole_mask)
        template_gallery.append((members[0], clean_frame, hole_mask))

    # 掛載 7 張僅差 0~1px 位移的同款模板
    for fn, (tmpl_exemplar, dx, dy) in NEAR_MATCH_MAP.items():
        orig_arr = orig_imgs[fn]
        oh, ow = orig_arr.shape[:2]
        t_frame, t_hole = exemplar_to_template[tmpl_exemplar]
        th, tw = t_frame.shape[:2]

        shifted_hole = np.zeros((oh, ow), dtype=bool)
        shifted_frame = orig_arr.copy()
        for y in range(oh):
            ty = y + dy
            for x in range(ow):
                tx = x + dx
                if 0 <= ty < th and 0 <= tx < tw:
                    shifted_hole[y, x] = t_hole[ty, tx]
                    if shifted_hole[y, x]:
                        shifted_frame[y, x] = [0, 0, 0, 0]
                    else:
                        shifted_frame[y, x] = t_frame[ty, tx]
        file_to_template[fn] = (shifted_frame, shifted_hole)

    return file_to_template, template_gallery


def build_special_template(fn: str, orig_arr: np.ndarray) -> Tuple[np.ndarray, np.ndarray]:
    """為特殊單獨框（88 盤龍金框、148/284 銀石框、191 紅白尖拱門框）建立精準 1x 外框與內孔遮罩。"""
    h, w = orig_arr.shape[:2]
    hole = np.zeros((h, w), dtype=bool)
    frame = orig_arr.copy()

    if fn == "face_88_0.png":
        # 盤龍金框內緣黑線座標於 x=7, x=36, y=18, y=49；內孔為 x in [8..35], y in [19..48]
        hole[19:49, 8:36] = True
    elif fn in ("face_148_0.png", "face_284_0.png"):
        # 銀石斜紋框（43x50），四周各有 5px 框寬
        hole[5:45, 5:38] = True
    elif fn == "face_191_0.png":
        # 紅白尖拱門框（45x52）：保留外圍磚拱與拱頂黑線，取尖拱內壁中心開孔
        # 下方對稱矩形區 y in [20..46], x in [10..34]，向上收斂至 y=9 尖頂
        for y in range(9, 47):
            if y >= 21:
                x_left, x_right = 9, 35
            else:
                # 線性由 y=9 (半寬 2) 擴至 y=21 (半寬 13)
                t = (y - 9) / 12.0
                half = int(round(2 + 11 * t))
                x_left = 22 - half
                x_right = 22 + half
            hole[y, x_left:x_right + 1] = True
    else:
        raise ValueError(f"Unknown special template: {fn}")

    frame[hole] = [0, 0, 0, 0]
    return frame, hole


def compose_framed_portrait(
    hd_path: str,
    frame_1x: np.ndarray,
    hole_1x: np.ndarray,
) -> Image.Image:
    """將 1x 圖框與內孔放大 6x，並將高清真人臉部置中嵌入內孔、加上微弱內陰影後疊上銳利原框。"""
    h1, w1 = frame_1x.shape[:2]
    w6, h6 = w1 * SCALE, h1 * SCALE

    frame_6x = Image.fromarray(frame_1x, mode="RGBA").resize((w6, h6), Image.Resampling.NEAREST)
    hole_img_6x = Image.fromarray((hole_1x * 255).astype(np.uint8), mode="L").resize((w6, h6), Image.Resampling.NEAREST)
    hole_arr_6x = np.array(hole_img_6x) > 128

    ys, xs = np.where(hole_arr_6x)
    ax0, ax1 = int(xs.min()), int(xs.max()) + 1
    ay0, ay1 = int(ys.min()), int(ys.max()) + 1
    aw = ax1 - ax0
    ah = ay1 - ay0

    # 讀取高清無框真人頭像並等比例 Cover-Fit 填滿內孔（偏上 0.28 權重保護頭頂與五官）
    hd = Image.open(hd_path).convert("RGBA")
    hw, hh = hd.size
    scale = max(aw / float(hw), ah / float(hh))
    nw = max(1, int(round(hw * scale)))
    nh = max(1, int(round(hh * scale)))
    hd_scaled = hd.resize((nw, nh), Image.Resampling.LANCZOS)

    crop_x = max(0, (nw - aw) // 2)
    crop_y = max(0, int(round((nh - ah) * 0.28)))
    hd_crop = hd_scaled.crop((crop_x, crop_y, crop_x + aw, crop_y + ah))

    face_layer = Image.new("RGBA", (w6, h6), (0, 0, 0, 0))
    face_layer.paste(hd_crop, (ax0, ay0))
    # 僅在內孔內保留人臉像素（多留 1px 餘裕防止 6x 格子鋸齒間隙）
    dilated_hole = hole_img_6x.filter(ImageFilter.MaxFilter(3))
    face_layer.putalpha(dilated_hole)

    # 內陰影（讓人物看起來真的位在畫框後方）
    frame_alpha = frame_6x.getchannel("A")
    shadow_alpha = frame_alpha.filter(ImageFilter.GaussianBlur(radius=3.0)).point(lambda a: int(a * 0.28))
    shadow_layer = Image.new("RGBA", (w6, h6), (0, 0, 0, 0))
    shadow_solid = Image.new("RGBA", (w6, h6), (8, 6, 4, 255))
    shadow_solid.putalpha(shadow_alpha)
    shadow_layer.paste(shadow_solid, (0, 2))
    # 陰影只落入內孔中，絕對不溢出到外框透明外邊
    shadow_clipped = Image.composite(shadow_layer.getchannel("A"), Image.new("L", (w6, h6), 0), dilated_hole)
    shadow_layer.putalpha(shadow_clipped)

    out = Image.alpha_composite(face_layer, shadow_layer)
    out = Image.alpha_composite(out, frame_6x)

    # 確保外框原本是透明的外圍保持 100% 透明（原圖在 6x 下若為外部透明且非孔洞）
    orig_outer_opaque = ((frame_1x[:, :, 3] > 0) | hole_1x).astype(np.uint8) * 255
    valid_alpha_6x = Image.fromarray(orig_outer_opaque, mode="L").resize((w6, h6), Image.Resampling.NEAREST)
    final_alpha = Image.composite(out.getchannel("A"), Image.new("L", (w6, h6), 0), valid_alpha_6x)
    out.putalpha(final_alpha)
    return out


def compose_oval_portrait(hd_path: str, orig_arr: np.ndarray) -> Image.Image:
    """為無裝飾框之 18 張橢圓素底肖像製作平滑 6x 橢圓肖像剪影 + 微細暗邊框。"""
    h1, w1 = orig_arr.shape[:2]
    w6, h6 = w1 * SCALE, h1 * SCALE

    # 從原圖不透明區塊找出外切橢圓參數（中心與半徑略為貼齊原始剪影）
    ys, xs = np.where(orig_arr[:, :, 3] > 0)
    ox0, ox1 = int(xs.min()) * SCALE, (int(xs.max()) + 1) * SCALE
    oy0, oy1 = int(ys.min()) * SCALE, (int(ys.max()) + 1) * SCALE
    ow = ox1 - ox0
    oh = oy1 - oy0

    # 建立高倍率超取樣橢圓遮罩達成絲滑抗鋸齒
    ss = 2
    mask_ss = Image.new("L", (w6 * ss, h6 * ss), 0)
    draw_ss = ImageDraw.Draw(mask_ss)
    draw_ss.ellipse([ox0 * ss + 2, oy0 * ss + 2, ox1 * ss - 3, oy1 * ss - 3], fill=255)
    oval_mask = mask_ss.resize((w6, h6), Image.Resampling.LANCZOS)

    # 1.5px 柔細深棕外邊框（讓肖像在對話框中有俐落邊緣收尾）
    ring_ss = Image.new("RGBA", (w6 * ss, h6 * ss), (0, 0, 0, 0))
    draw_r = ImageDraw.Draw(ring_ss)
    draw_r.ellipse([ox0 * ss + 2, oy0 * ss + 2, ox1 * ss - 3, oy1 * ss - 3], outline=(38, 30, 24, 210), width=4)
    ring = ring_ss.resize((w6, h6), Image.Resampling.LANCZOS)

    hd = Image.open(hd_path).convert("RGBA")
    hw, hh = hd.size
    scale = max(ow / float(hw), oh / float(hh))
    nw = max(1, int(round(hw * scale)))
    nh = max(1, int(round(hh * scale)))
    hd_scaled = hd.resize((nw, nh), Image.Resampling.LANCZOS)
    cx = max(0, (nw - ow) // 2)
    cy = max(0, int(round((nh - oh) * 0.25)))
    hd_crop = hd_scaled.crop((cx, cy, cx + ow, cy + oh))

    out = Image.new("RGBA", (w6, h6), (0, 0, 0, 0))
    out.paste(hd_crop, (ox0, oy0))
    out.putalpha(oval_mask)
    out = Image.alpha_composite(out, ring)
    return out


def main() -> int:
    os.makedirs(SCRATCH_DIR, exist_ok=True)
    ensure_backup()

    orig_files = sorted(
        [f for f in os.listdir(ORIG_DIR) if FACE_RE.match(f)],
        key=lambda s: tuple(int(x) for x in s[:-4].split("_")[1:]),
    )
    orig_imgs = {fn: np.array(Image.open(os.path.join(ORIG_DIR, fn)).convert("RGBA"), dtype=np.uint8) for fn in orig_files}

    file_to_template, template_gallery = build_cluster_templates(orig_imgs)
    print(f"Built {len(template_gallery)} cluster templates covering {len(file_to_template)}/{len(orig_files)} faces.")

    # 輸出 18 組模板提取檢錯表（左：樣本原圖，右：淨化後 1x 圖框＋洋紅內孔標記）
    cell = 96
    cols = 8
    rows = (len(template_gallery) * 2 + cols - 1) // cols
    t_sheet = Image.new("RGBA", (cols * cell, rows * cell), (28, 30, 36, 255))
    for i, (ex_fn, c_frame, hole) in enumerate(template_gallery):
        vis_frame = c_frame.copy()
        vis_frame[hole] = [255, 0, 255, 255]
        for sub_i, arr in enumerate((orig_imgs[ex_fn], vis_frame)):
            r, c = divmod(i * 2 + sub_i, cols)
            im = Image.fromarray(arr)
            sc = min((cell - 8) / im.width, (cell - 8) / im.height)
            rim = im.resize((int(im.width * sc), int(im.height * sc)), Image.Resampling.NEAREST)
            t_sheet.paste(rim, (c * cell + (cell - rim.width) // 2, r * cell + (cell - rim.height) // 2), rim)
    t_debug_path = os.path.join(SCRATCH_DIR, "bg_templates_debug.png")
    t_sheet.save(t_debug_path)
    print(f"Saved clean template debug sheet -> {t_debug_path}")

    # 執行全部 296 張合框輸出
    counts = collections.Counter()
    for fn in orig_files:
        hd_src = os.path.join(RAW_HD_DIR, fn)
        out_dst = os.path.join(OUT_DIR, fn)
        if not os.path.exists(hd_src):
            raise FileNotFoundError(f"Missing raw HD portrait: {hd_src}")

        if fn == "face_277_0.png":
            shutil.copy2(hd_src, out_dst)
            counts["guardian_raw"] += 1
        elif fn in file_to_template:
            frame_1x, hole_1x = file_to_template[fn]
            out_img = compose_framed_portrait(hd_src, frame_1x, hole_1x)
            out_img.save(out_dst)
            counts["template_framed"] += 1
        elif fn in ("face_88_0.png", "face_148_0.png", "face_284_0.png", "face_191_0.png"):
            frame_1x, hole_1x = build_special_template(fn, orig_imgs[fn])
            out_img = compose_framed_portrait(hd_src, frame_1x, hole_1x)
            out_img.save(out_dst)
            counts["special_framed"] += 1
        elif fn in OVAL_FRAMELESS:
            out_img = compose_oval_portrait(hd_src, orig_imgs[fn])
            out_img.save(out_dst)
            counts["oval_frameless"] += 1
        else:
            raise RuntimeError(f"Unclassified portrait: {fn}")

    print("Composition counts:", dict(counts), "total:", sum(counts.values()))

    # 產出涵蓋各種圖框與所有主角/特殊角色的驗收拼圖
    preview_picks = [
        "face_0_0.png", "face_0_1.png", "face_1_0.png", "face_2_0.png",
        "face_3_0.png", "face_4_0.png", "face_5_0.png", "face_7_0.png",
        "face_8_0.png", "face_9_0.png", "face_10_0.png", "face_11_0.png",
        "face_15_0.png", "face_23_0.png", "face_88_0.png", "face_116_0.png",
        "face_118_0.png", "face_128_0.png", "face_140_0.png", "face_148_0.png",
        "face_166_0.png", "face_167_0.png", "face_180_0.png", "face_191_0.png",
        "face_192_0.png", "face_203_0.png", "face_220_0.png", "face_221_0.png",
        "face_233_0.png", "face_256_0.png", "face_258_0.png", "face_261_0.png",
        "face_277_0.png", "face_286_0.png", "face_290_0.png", "face_299_0.png",
    ]
    preview_picks = [
        f for f in preview_picks if os.path.exists(os.path.join(OUT_DIR, f))
    ]
    p_cell = 148
    p_cols = 6
    p_rows = (len(preview_picks) + p_cols - 1) // p_cols
    p_sheet = Image.new("RGBA", (p_cols * p_cell, p_rows * p_cell), (24, 26, 32, 255))
    for i, fn in enumerate(preview_picks):
        r, c = divmod(i, p_cols)
        im = Image.open(os.path.join(OUT_DIR, fn)).convert("RGBA")
        sc = min((p_cell - 10) / im.width, (p_cell - 10) / im.height)
        rim = im.resize((int(im.width * sc), int(im.height * sc)), Image.Resampling.LANCZOS)
        p_sheet.paste(rim, (c * p_cell + (p_cell - rim.width) // 2, r * p_cell + (p_cell - rim.height) // 2), rim)
    p_path = os.path.join(SCRATCH_DIR, "bg_framed_portraits_preview.png")
    p_sheet.save(p_path)
    print(f"Saved framed preview sheet -> {p_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
