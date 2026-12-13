# -*- coding: utf-8 -*-
"""
將 8 張真實攝影級 3D PBR 材質進行高通亮度均衡與數學無縫平鋪後處理，
並組裝為 2x4（1024x2048）材質圖集 Redist/Data/RealisticMaterials/material_atlas.png。
"""

import argparse
import os
import sys
import numpy as np
from PIL import Image, ImageFilter

REPO_ROOT = r"D:\github_games\U7Revisited"
OUT_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "RealisticMaterials")
TILES_DIR = os.path.join(OUT_DIR, "tiles")
ATLAS_PATH = os.path.join(OUT_DIR, "material_atlas.png")

TILE_SIZE = 512
COLS = 2
ROWS = 4

SLOT_NAMES = [
    "grass",
    "dirt",
    "cobble",
    "stone",
    "wood",
    "sand",
    "roof_tile",
    "fabric_plaster",
]


def equalize_illumination(arr: np.ndarray) -> np.ndarray:
    """移除低頻明暗不均（避免平鋪出現棋盤光影），同時保留整體真實色調與高頻紋理"""
    img = Image.fromarray(arr.astype(np.uint8), mode="RGB")
    # 使用環繞擴展邊界以避免邊緣模糊滲暗
    pad = 96
    padded = np.pad(arr, ((pad, pad), (pad, pad), (0, 0)), mode="wrap")
    low = Image.fromarray(padded.astype(np.uint8), mode="RGB").filter(
        ImageFilter.GaussianBlur(radius=64)
    )
    low_arr = np.array(low, dtype=np.float32)[pad : pad + TILE_SIZE, pad : pad + TILE_SIZE, :]
    mean_rgb = arr.mean(axis=(0, 1), keepdims=True)
    balanced = arr.astype(np.float32) - (low_arr - mean_rgb) * 0.72
    return np.clip(balanced, 0, 255).astype(np.uint8)


def make_seamless(arr: np.ndarray, blend_width: int = 56) -> np.ndarray:
    """透過 50% 環繞位移搭配雙向平滑餘弦遮罩消除四邊接縫"""
    h, w, _ = arr.shape
    half_h, half_w = h // 2, w // 2
    shifted = np.roll(np.roll(arr, half_h, axis=0), half_w, axis=1).astype(np.float32)
    orig = arr.astype(np.float32)

    # 在 shifted 的中心十字（即原圖的邊界處）用 orig 的內部連續紋理覆蓋，或反之：
    # 這裡在 orig 四邊向內 blend_width 像素內逐步過度至 shifted（shifted 中心正好連續無縫，但為了將接縫隱藏在內部過渡區，
    # 改採對角距離場混合 orig 與 shifted，確保邊界處權重連續）。
    y = np.linspace(-1.0, 1.0, h)[:, None]
    x = np.linspace(-1.0, 1.0, w)[None, :]
    # 越接近中心點 (0,0) 權重趨近 1（完全取 orig），越接近四邊權重平緩過渡到 0（取 shifted，而 shifted 的四邊正是 orig 的中心！）
    edge_dist = np.minimum(1.0 - np.abs(x), 1.0 - np.abs(y))
    t = np.clip(edge_dist / (blend_width / (w * 0.5)), 0.0, 1.0)
    weight = 0.5 - 0.5 * np.cos(np.pi * t)
    weight = weight[:, :, None]

    # 當在四邊（weight=0）取 shifted，對邊剛好相接的是原圖中心同一位置前後像素，達到無縫平鋪
    out = orig * weight + shifted * (1.0 - weight)
    return np.clip(out, 0, 255).astype(np.uint8)


def process_tile(src_path: str, slot_name: str) -> Image.Image:
    im = Image.open(src_path).convert("RGB").resize((TILE_SIZE, TILE_SIZE), Image.Resampling.LANCZOS)
    arr = np.array(im, dtype=np.uint8)
    arr = equalize_illumination(arr)
    arr = make_seamless(arr)
    tile_img = Image.fromarray(arr, mode="RGB")
    tile_img.save(os.path.join(TILES_DIR, f"{slot_name}.png"), format="PNG")
    return tile_img


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("sources", nargs=8, help="8 source image paths for slots 0..7")
    args = parser.parse_args()

    os.makedirs(TILES_DIR, exist_ok=True)
    atlas = Image.new("RGB", (TILE_SIZE * COLS, TILE_SIZE * ROWS))

    issues = []
    for idx, (src, name) in enumerate(zip(args.sources, SLOT_NAMES)):
        if not os.path.exists(src):
            print(f"ERROR: missing source for slot {idx} ({name}): {src}")
            sys.exit(1)
        tile = process_tile(src, name)
        arr = np.array(tile)
        std = float(arr.std())
        if std < 6.0:
            issues.append(f"slot {idx} ({name}) low std={std:.2f}")
        col = idx % COLS
        row = idx // COLS
        atlas.paste(tile, (col * TILE_SIZE, row * TILE_SIZE))
        print(f"Slot {idx} [{name}]: processed 512x512 seamless tile (std={std:.2f})")

    atlas.save(ATLAS_PATH, format="PNG")
    print(f"Saved 1024x2048 atlas to {ATLAS_PATH}")
    if issues:
        print("QUALITY ISSUES:", issues)
        sys.exit(2)


if __name__ == "__main__":
    main()
