#!/usr/bin/env python3
"""將原版紙牌外框提取為 4x 乾淨底板，並將高清真人全身站姿照去背合成為 532x544 HD 紙牌貼圖。"""

import argparse
import json
import os
import sys
from collections import deque
from typing import Dict, List, Tuple

import numpy as np
from PIL import Image, ImageFilter

REPO_ROOT = r"d:\github_games\U7Revisited"
GUMPS_PATH = os.path.join(REPO_ROOT, "Redist", "Images", "GUI", "gumps.png")
OUT_BG_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "Paperdolls")
OUT_SI_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "Paperdolls_SI")
WORK_DIR = os.path.join(REPO_ROOT, "Tools", "paperdolls_work")
FRAMES_4X_DIR = os.path.join(WORK_DIR, "frames_4x")
RAW_GEN_DIR = os.path.join(WORK_DIR, "raw_generated")

SCRATCH_DIR = r"C:\Users\byron\.gemini\antigravity\brain\238469c4-4dc8-46a1-9b31-0f81ba8c5cab\scratch"

# 原版 gumps.png 內 11 種紙牌座標（對應 Source/U7GumpPaperdoll.h::m_paperdollData）
PAPERDOLL_SPECS: List[Tuple[int, str, int, int]] = [
    (0, "male_avatar", 498, 642),
    (1, "female_avatar", 631, 642),
    (2, "iolo", 764, 642),
    (3, "shamino", 1030, 642),
    (4, "dupre", 365, 779),
    (5, "spark", 897, 642),
    (6, "sentri", 631, 779),
    (7, "tseramed", 1030, 779),
    (8, "jaana", 498, 779),
    (9, "katrina", 897, 779),
    (10, "julia", 764, 779),
]

ORIG_W = 133
ORIG_H = 136
SCALE = 4
HD_W = ORIG_W * SCALE   # 532
HD_H = ORIG_H * SCALE   # 544

BROWN_RGBA = np.array([116, 68, 4, 255], dtype=np.uint8)
LINE_RGBA = np.array([92, 92, 252, 255], dtype=np.uint8)

# 每個紙牌索引的中心點與尺寸約略參數（1x 座標，合成時乘以 SCALE）
ORIG_CHAR_X_CENTER = 77.5
ORIG_CHAR_MAX_W = 58.0  # 限制寬度約 232px (x in [194, 426]) 避免遮蓋裝備槽


def extract_clean_frames() -> Dict[int, Dict[str, int]]:
    """從 gumps.png 提取 11 張紙牌原圖，清除人物像素並保留外框與引導線，放大 4 倍成 532x544。"""
    os.makedirs(FRAMES_4X_DIR, exist_ok=True)
    os.makedirs(SCRATCH_DIR, exist_ok=True)

    gumps = Image.open(GUMPS_PATH).convert("RGBA")
    raw_crops: Dict[int, np.ndarray] = {}
    line_union = np.zeros((ORIG_H, ORIG_W), dtype=bool)

    for idx, name, x, y in PAPERDOLL_SPECS:
        crop = np.array(gumps.crop((x, y, x + ORIG_W, y + ORIG_H)), dtype=np.uint8)
        raw_crops[idx] = crop
        line_union |= np.all(crop == LINE_RGBA, axis=-1)

    metrics: Dict[int, Dict[str, int]] = {}
    preview_tiles: List[Image.Image] = []

    for idx, name, x, y in PAPERDOLL_SPECS:
        orig = raw_crops[idx].copy()

        # 量測原版人物在內部區域的 Y 邊界，作為身高比例依據
        sub = orig[3:114, 44:108]
        is_brown = np.all(sub == BROWN_RGBA, axis=-1)
        is_line = np.all(sub == LINE_RGBA, axis=-1)
        char_mask = ~(is_brown | is_line)
        ys, xs = np.where(char_mask)
        y_min = int(ys.min()) + 3 if len(ys) > 0 else 7
        y_max = int(ys.max()) + 3 if len(ys) > 0 else 112
        metrics[idx] = {"name": name, "orig_y_min": y_min, "orig_y_max": y_max}

        # 建立乾淨 1x 底板：清除 x=[43..110], y=[3..114] 內的人物像素，並復原淡紫藍引導線
        # （排除誤捕的孤立像素 y=80, x=70）
        clean = orig.copy()
        for ry in range(3, 114):
            for rx in range(43, 110):
                if line_union[ry, rx] and not (ry == 80 and rx == 70):
                    clean[ry, rx] = LINE_RGBA
                else:
                    clean[ry, rx] = BROWN_RGBA

        # 特別清除少數可能超出 x=43..110 的裝備線旁邊小物（確保人物區乾淨）
        # 保留左外框/線(x<=42)、右外框/線(x>=110)、上框(y<=2)、文字區(y>=113)
        clean_img_1x = Image.fromarray(clean, mode="RGBA")
        clean_img_4x = clean_img_1x.resize((HD_W, HD_H), Image.Resampling.NEAREST)

        # 保存 4x 乾淨底板與 4x 原版 Alpha 遮罩
        frame_path = os.path.join(FRAMES_4X_DIR, f"frame_{idx}.png")
        clean_img_4x.save(frame_path)

        orig_alpha_4x = Image.fromarray(orig[:, :, 3], mode="L").resize((HD_W, HD_H), Image.Resampling.NEAREST)
        mask_path = os.path.join(FRAMES_4X_DIR, f"mask_{idx}.png")
        orig_alpha_4x.save(mask_path)

        preview_tiles.append(clean_img_4x.resize((266, 272), Image.Resampling.NEAREST))

    # 儲存計量 JSON
    metrics_path = os.path.join(FRAMES_4X_DIR, "metrics.json")
    with open(metrics_path, "w", encoding="utf-8") as f:
        json.dump(metrics, f, indent=2, ensure_ascii=False)

    # 輸出總覽預覽圖至 scratch 檢驗
    cols = 4
    rows = 3
    tile_w, tile_h = 266, 272
    sheet = Image.new("RGBA", (cols * tile_w + 30, rows * tile_h + 20), (24, 24, 28, 255))
    for i, tile in enumerate(preview_tiles):
        r, c = divmod(i, cols)
        sheet.paste(tile, (c * (tile_w + 10), r * (tile_h + 10)), tile)
    preview_path = os.path.join(SCRATCH_DIR, "clean_paperdoll_frames_4x.png")
    sheet.save(preview_path)
    print(f"Extracted {len(PAPERDOLL_SPECS)} clean 4x frames -> {FRAMES_4X_DIR}")
    print(f"Preview sheet -> {preview_path}")
    return metrics


def remove_chroma_bg(img: Image.Image, key_mode: str) -> Image.Image:
    """使用邊界四隅洪泛填充 + 色度差距離進行高精度去背，並僅對邊緣半透明像素執行 despill。"""
    rgba = np.array(img.convert("RGBA"), dtype=np.float32)
    h, w, _ = rgba.shape
    r = rgba[:, :, 0]
    g = rgba[:, :, 1]
    b = rgba[:, :, 2]

    # 以四角樣本平均作為背景基準色（避免生圖偶爾色溫偏移）
    corners = np.concatenate([
        rgba[0:6, 0:6, :3].reshape(-1, 3),
        rgba[0:6, w - 6:w, :3].reshape(-1, 3),
        rgba[h - 6:h, 0:6, :3].reshape(-1, 3),
        rgba[h - 6:h, w - 6:w, :3].reshape(-1, 3),
    ], axis=0)
    bg_rgb = np.median(corners, axis=0)

    if key_mode == "magenta":
        # 品紅背景：R 與 B 高、G 相對較低
        chroma_excess = np.minimum(r, b) - g
        dist_bg = np.linalg.norm(rgba[:, :, :3] - bg_rgb, axis=-1)
        is_bg_cand = (dist_bg < 105.0) & (chroma_excess > 35.0)
        soft_cand = (dist_bg < 145.0) & (chroma_excess > 18.0)
        inner_seed = (dist_bg < 60.0) & (chroma_excess > 85.0)
    else:
        # 綠幕背景：G 高於 max(R, B)
        chroma_excess = g - np.maximum(r, b)
        dist_bg = np.linalg.norm(rgba[:, :, :3] - bg_rgb, axis=-1)
        is_bg_cand = (dist_bg < 110.0) & (chroma_excess > 28.0)
        soft_cand = (dist_bg < 155.0) & (chroma_excess > 12.0)
        inner_seed = (dist_bg < 60.0) & (chroma_excess > 85.0)

    # 從圖片四條外邊＋極高純度封閉背景核心（手臂內側空隙等）進行 8-連通 BFS
    bg_mask = np.zeros((h, w), dtype=bool)
    q = deque()
    for x in range(w):
        for y in (0, h - 1):
            if is_bg_cand[y, x] and not bg_mask[y, x]:
                bg_mask[y, x] = True
                q.append((y, x))
    for y in range(h):
        for x in (0, w - 1):
            if is_bg_cand[y, x] and not bg_mask[y, x]:
                bg_mask[y, x] = True
                q.append((y, x))
    seed_ys, seed_xs = np.where(inner_seed & (~bg_mask))
    for sy, sx in zip(seed_ys.tolist(), seed_xs.tolist()):
        bg_mask[sy, sx] = True
        q.append((sy, sx))

    while q:
        cy, cx = q.popleft()
        for dy in (-1, 0, 1):
            ny = cy + dy
            if ny < 0 or ny >= h:
                continue
            for dx in (-1, 0, 1):
                nx = cx + dx
                if 0 <= nx < w and not bg_mask[ny, nx] and is_bg_cand[ny, nx]:
                    bg_mask[ny, nx] = True
                    q.append((ny, nx))

    # 在邊界外擴 2px 檢查柔邊過渡區（soft_cand）
    alpha = np.ones((h, w), dtype=np.float32) * 255.0
    alpha[bg_mask] = 0.0

    # 計算距離背景遮罩 3 像素內的邊緣帶（MaxFilter(7) 覆蓋邊緣微光暈）
    mask_img = Image.fromarray((bg_mask * 255).astype(np.uint8), mode="L")
    dilated = np.array(mask_img.filter(ImageFilter.MaxFilter(7))) > 0
    edge_band = dilated & (~bg_mask)

    # 邊緣帶柔化與溢色抑制（Despill）
    if key_mode == "magenta":
        edge_soft = edge_band & soft_cand
        # 按 chroma_excess 線性衰減 alpha
        factor = np.clip((chroma_excess - 12.0) / 38.0, 0.0, 1.0)
        alpha[edge_soft] = (1.0 - factor[edge_soft]) * 255.0
        # 僅在邊緣帶壓低過高 R/B，保留綠衣角色內部紅頭巾或膚色
        r_new = np.where(edge_band & (r > g + 8.0), g + 8.0 + (r - g - 8.0) * 0.20, r)
        b_new = np.where(edge_band & (b > g + 8.0), g + 8.0 + (b - g - 8.0) * 0.20, b)
        rgba[:, :, 0] = r_new
        rgba[:, :, 2] = b_new
    else:
        edge_soft = edge_band & soft_cand
        factor = np.clip((chroma_excess - 8.0) / 34.0, 0.0, 1.0)
        alpha[edge_soft] = (1.0 - factor[edge_soft]) * 255.0
        # Global Green-Screen Despill：此 12 位綠幕角色皆非綠衣，消除金屬盔甲與邊緣的綠幕反光溢色
        neutral = np.maximum(r, b)
        spill = np.maximum(0.0, g - neutral)
        fg_mask = ~bg_mask
        active_spill = fg_mask & (spill > 4.0)
        rgba[:, :, 1] = np.where(fg_mask, np.minimum(g, neutral), g)
        rgba[:, :, 0] = np.where(active_spill, np.minimum(255.0, r + spill * 0.12), r)
        rgba[:, :, 2] = np.where(active_spill, np.minimum(255.0, b + spill * 0.12), b)

    rgba[:, :, 3] = alpha
    out = Image.fromarray(np.clip(rgba, 0, 255).astype(np.uint8), mode="RGBA")
    return out


def compose_one(
    raw_path: str,
    frame_idx: int,
    key_mode: str,
    out_path: str,
    metrics: Dict[int, Dict[str, int]],
    y_top_override: int = -1,
    y_bot_override: int = -1,
) -> None:
    """將單張高清全身圖去背、按原版比例對齊並疊合至 4x 乾淨底板，套用原版外框遮罩輸出。"""
    src = Image.open(raw_path).convert("RGBA")
    cutout = remove_chroma_bg(src, key_mode)

    # 找出純淨非透明緊密包圍盒（排除殘留極低 alpha 雜點）
    arr = np.array(cutout)
    solid = arr[:, :, 3] > 28
    ys, xs = np.where(solid)
    if len(ys) == 0:
        raise RuntimeError(f"去背後人物為空：{raw_path}")
    x0, x1 = int(xs.min()), int(xs.max()) + 1
    y0, y1 = int(ys.min()), int(ys.max()) + 1
    cropped = cutout.crop((x0, y0, x1, y1))

    # 計算目標垂直區間（4x）
    m = metrics[frame_idx]
    target_y_top = (m["orig_y_min"] * SCALE) if y_top_override < 0 else y_top_override
    target_y_bot = (m["orig_y_max"] * SCALE + 3) if y_bot_override < 0 else y_bot_override
    # 不得超過 y=452（CARRYING 從 y=456 開始）
    target_y_bot = min(target_y_bot, 452)
    target_h = max(64, target_y_bot - target_y_top + 1)

    cw, ch = cropped.size
    scale_h = target_h / float(ch)
    max_w = int(ORIG_CHAR_MAX_W * SCALE)  # ~232px
    scale_w = max_w / float(cw)
    fit_scale = min(scale_h, scale_w)

    new_w = max(1, int(round(cw * fit_scale)))
    new_h = max(1, int(round(ch * fit_scale)))
    resized = cropped.resize((new_w, new_h), Image.Resampling.LANCZOS)

    # 腳底貼齊 target_y_bot（若寬度受限使高度變矮，往下靠腳對齊）
    paste_y = target_y_bot - new_h + 1
    paste_x = int(round(ORIG_CHAR_X_CENTER * SCALE - new_w * 0.5))

    frame_path = os.path.join(FRAMES_4X_DIR, f"frame_{frame_idx}.png")
    mask_path = os.path.join(FRAMES_4X_DIR, f"mask_{frame_idx}.png")
    base = Image.open(frame_path).convert("RGBA")
    orig_alpha = Image.open(mask_path).convert("L")

    # 在棕色內板區域繪製極柔和接觸陰影（偏移 +2, +3, alpha ~ 55）
    shadow_layer = Image.new("RGBA", (HD_W, HD_H), (0, 0, 0, 0))
    char_alpha = resized.getchannel("A")
    shadow_alpha = char_alpha.point(lambda a: int(a * 0.22)).filter(ImageFilter.GaussianBlur(radius=2.0))
    shadow_solid = Image.new("RGBA", (new_w, new_h), (24, 12, 2, 255))
    shadow_solid.putalpha(shadow_alpha)
    shadow_layer.paste(shadow_solid, (paste_x + 3, paste_y + 3))
    # 陰影僅限制於人物活動內域，不污染邊框與底部 CARRYING 文字
    inner_clip = Image.new("L", (HD_W, HD_H), 0)
    inner_clip.paste(255, (164, 12, 444, 453))
    shadow_clipped_alpha = Image.composite(
        shadow_layer.getchannel("A"),
        Image.new("L", (HD_W, HD_H), 0),
        inner_clip,
    )
    shadow_layer.putalpha(shadow_clipped_alpha)

    composed = Image.alpha_composite(base, shadow_layer)

    char_layer = Image.new("RGBA", (HD_W, HD_H), (0, 0, 0, 0))
    char_layer.paste(resized, (paste_x, paste_y))
    # 強制保護 CARRYING/STONES 底部區及外框不外溢
    safe_clip = Image.new("L", (HD_W, HD_H), 0)
    safe_clip.paste(255, (160, 8, 452, 454))
    char_clipped_alpha = Image.composite(
        char_layer.getchannel("A"),
        Image.new("L", (HD_W, HD_H), 0),
        safe_clip,
    )
    char_layer.putalpha(char_clipped_alpha)

    composed = Image.alpha_composite(composed, char_layer)

    # 最終套用原版 4x Alpha 遮罩，確保外圍透明像素 100% 一致
    composed.putalpha(orig_alpha)

    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    composed.save(out_path)


def compose_all() -> None:
    """根據 manifest 合成全部 16 張（BG 11 + SI 5）紙牌人像並產生雙拼圖檢查表。"""
    metrics_path = os.path.join(FRAMES_4X_DIR, "metrics.json")
    if not os.path.exists(metrics_path):
        metrics = extract_clean_frames()
    else:
        with open(metrics_path, "r", encoding="utf-8") as f:
            raw_m = json.load(f)
            metrics = {int(k): v for k, v in raw_m.items()}

    # 格式：(game, paperdoll_idx, src_filename, frame_idx_for_border, chroma_mode)
    jobs = [
        ("bg", 0, "bg_0_male_avatar.png", 0, "green"),
        ("bg", 1, "bg_1_female_avatar.png", 1, "green"),
        ("bg", 2, "bg_2_iolo.png", 2, "green"),
        ("bg", 3, "bg_3_shamino.png", 3, "magenta"),
        ("bg", 4, "bg_4_dupre.png", 4, "green"),
        ("bg", 5, "bg_5_spark.png", 5, "magenta"),
        ("bg", 6, "bg_6_sentri.png", 6, "green"),
        ("bg", 7, "bg_7_tseramed.png", 7, "magenta"),
        ("bg", 8, "bg_8_jaana.png", 8, "green"),
        ("bg", 9, "bg_9_katrina.png", 9, "green"),
        ("bg", 10, "bg_10_julia.png", 10, "green"),
        ("si", 0, "si_0_male_avatar.png", 0, "green"),
        ("si", 1, "si_1_female_avatar.png", 1, "green"),
        ("si", 2, "si_2_iolo.png", 2, "green"),
        ("si", 3, "si_3_shamino.png", 3, "magenta"),
        ("si", 4, "si_4_dupre.png", 4, "green"),
    ]

    bg_tiles: List[Image.Image] = []
    si_tiles: List[Image.Image] = []

    for game, idx, src_name, border_idx, key_mode in jobs:
        src_path = os.path.join(RAW_GEN_DIR, src_name)
        if not os.path.exists(src_path):
            print(f"[SKIP] Missing generated image: {src_path}")
            continue
        out_dir = OUT_BG_DIR if game == "bg" else OUT_SI_DIR
        out_path = os.path.join(out_dir, f"paperdoll_{idx}.png")
        compose_one(src_path, border_idx, key_mode, out_path, metrics)
        print(f"[OK] {game.upper()} paperdoll_{idx}.png <- {src_name} ({key_mode})")
        thumb = Image.open(out_path).convert("RGBA").resize((266, 272), Image.Resampling.LANCZOS)
        if game == "bg":
            bg_tiles.append(thumb)
        else:
            si_tiles.append(thumb)

    def save_sheet(tiles: List[Image.Image], path: str) -> None:
        if not tiles:
            return
        cols = 4
        rows = (len(tiles) + cols - 1) // cols
        tw, th = 266, 272
        sheet = Image.new("RGBA", (cols * tw + 30, rows * th + 20), (24, 24, 28, 255))
        for i, t in enumerate(tiles):
            r, c = divmod(i, cols)
            sheet.paste(t, (c * (tw + 10), r * (th + 10)), t)
        sheet.save(path)
        print(f"Saved review sheet -> {path}")

    save_sheet(bg_tiles, os.path.join(SCRATCH_DIR, "hd_paperdolls_bg_sheet.png"))
    save_sheet(si_tiles, os.path.join(SCRATCH_DIR, "hd_paperdolls_si_sheet.png"))


def main() -> int:
    parser = argparse.ArgumentParser(description="U7Revisited 紙牌底板提取與高清真人合成工具")
    parser.add_argument("--extract-frames", action="store_true", help="提取 4x 乾淨原版外框底板")
    parser.add_argument("--compose", action="store_true", help="合成所有已完成的高清人物至紙牌底板")
    args = parser.parse_args()

    if args.extract_frames:
        extract_clean_frames()
    if args.compose:
        compose_all()
    if not args.extract_frames and not args.compose:
        parser.print_help()
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
