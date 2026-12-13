# -*- coding: utf-8 -*-
"""
《創世紀 7：巨蛇之島》 (Serpent Isle) 獨立資產建置與中文化移植工具：
1. 複製巨蛇之島原版 STATIC 檔案至 Redist/Data/SI/STATIC/
2. 解析原版 BG/SI SHAPES.VGA 進行逐 Frame 像素比對，將同像素（同 ID 或跨 ID）繼承高精度 3D 模型/幾何，
   將 72 個「同名異圖」與所有 SI 專屬立體建築／船艦／家具以原版 SHAPES.VGA 材料自動切面轉 3D Cuboid，
   並保留 22 種 SI 屋頂供 C++ RoofMeshes 產生 3D 斜頂屋頂
3. 產生 SI 專屬 roofimages_si.csv、terrain_walkable_si.csv 與 object_walkability_si.csv
4. 從 SI 原版 mainshp.flx 擷取繁體中文／原版標題標誌製作 Redist/Images/title_si.png
5. 匯入 Ultima7-SI-zh-TW 繁體中文化並產出 256 支繁中 NPC 腳本＋原版傳送風暴開場 si_intro_script.lua
6. 產生獨立引擎設定檔 Redist/Data/si_engine.cfg
"""

import argparse
import hashlib
import json
import os
import pathlib
import re
import shutil
import struct
from collections import Counter

from PIL import Image

REPO_ROOT = pathlib.Path(r"D:\github_games\U7Revisited")
REDIST_DIR = REPO_ROOT / "Redist"
DATA_DIR = REDIST_DIR / "Data"
IMAGES_DIR = REDIST_DIR / "Images"

SI_ROOT_SRC = pathlib.Path(r"D:\github_games\Ultima7_All_zhTW\Ultima_7_SI")
SI_STATIC_SRC = SI_ROOT_SRC / "STATIC"
SI_PATCH_SRC = SI_ROOT_SRC / "patch"
SI_ZH_REPO = pathlib.Path(r"D:\github_games\Ultima7-SI-zh-TW")

SI_DATA_DIR = DATA_DIR / "SI"
SI_STATIC_DST = SI_DATA_DIR / "STATIC"
SI_LOC_DIR = DATA_DIR / "Localization_SI" / "zh-TW"
SI_SCRIPTS_DIR = DATA_DIR / "Scripts_SI"

BG_STATIC_DIR = DATA_DIR / "U7" / "STATIC"
BG_LOC_DIR = DATA_DIR / "Localization" / "zh-TW"
BG_SCRIPTS_DIR = DATA_DIR / "Scripts"

# SI 22 種屋頂形狀（對應 PathfindingSystem::IsRoofShape）
SI_ROOF_SHAPES = {
    156, 161, 162, 164, 165, 166, 167, 169,
    170, 171, 172, 173, 174, 175, 223, 394,
    908, 954, 956, 962, 963, 966,
}

# SI 山頂洞穴天花板形狀（對應 PathfindingSystem::IsMountainTopShape）
SI_MOUNTAIN_TOP_SHAPES = {180, 182, 183, 324, 969, 983}

# 有機／生物／人物／花草／極小道具排除詞（避免誤轉成方塊 Cuboid）
ORGANIC_OR_SMALL_KEYWORDS = (
    "avatar", "man", "woman", "child", "toddler", "guard", "pikeman", "knight",
    "paladin", "mage", "wizard", "sage", "fighter", "pirate", "beggar", "barkeep",
    "shopkeeper", "blacksmith", "jester", "entertainer", "noble", "peasant",
    "wench", "servant", "monk", "gargoyle", "cyclops", "troll", "goblin", "liche",
    "skeleton", "ghost", "dragon", "drake", "hydra", "wolf", "fox", "deer", "horse",
    "unicorn", "cow", "sheep", "dog", "cat", "mouse", "rat", "rabbit", "scorpion",
    "spider", "snake", "serpent", "alligator", "bird", "penguin", "fish", "harpie",
    "golem", "gremlin", "headless", "wisp", "emp", "batlin", "body", "corpse",
    "tree", "plant", "bush", "flower", "grass", "shrub", "vine", "fern", "mushroom",
    "reagent", "potion", "scroll", "book", "food", "bread", "meat", "cheese", "apple",
    "key", "gold", "coin", "gem", "ring", "amulet", "necklace", "earring",
    "sword", "axe", "bow", "arrow", "bolt", "dagger", "mace", "halberd", "shield",
    "helm", "armor", "cloak", "boots", "gloves", "robe", "shirt", "pants", "belt",
    "torch", "candle", "lamp", "lantern", "fire", "flame", "smoke", "spark", "spell",
    "egg", "barge", "orb", "hourglass", "bag", "backpack", "pouch", "bottle", "cup",
    "mug", "plate", "fork", "spoon", "knife", "cloth map", "map",
)

# 強烈適合以原版材料切面轉為 3D Cuboid 的建築／船艦／結構／塊狀家具類別詞
CUBOID_STRUCTURE_KEYWORDS = (
    "wall", "door", "gate", "portcullis", "bars", "bridge", "ship",
    "hull", "rail", "mast", "mountain", "rock", "cliff", "pillar", "column", "arch",
    "table", "desk", "bench", "bed", "chest", "crate", "barrel", "keg", "counter",
    "shelf", "bookcase", "cabinet", "dresser", "stairs", "steps", "platform",
    "pedestal", "altar", "throne", "fence", "window", "hearth", "fireplace", "oven",
    "forge", "anvil", "well", "trough", "dock", "pier", "fortress", "tower", "tent",
    "block", "stone", "statue", "seat", "chair", "stool", "coffin", "sarcophagus",
    "loom", "clock", "bell", "cart", "wagon", "banner", "sign", "gravestone",
)

# 水平地面／甲板／雪冰水面詞（height <= 1 時優先 FLAT 或 ANIMFLAT）
FLAT_SURFACE_KEYWORDS = (
    "floor", "carpet", "rug", "deck", "path", "road", "paving", "pavement",
    "ice", "snow", "water", "lava", "blood", "moss", "plank", "swamp", "mud",
    "puddle", "rug", "mat", "grate", "stream", "river",
)


def read_flx_strings(flx_path: pathlib.Path) -> list[str]:
    """讀取 U7 TEXT.FLX 條目文字列表"""
    data = flx_path.read_bytes()
    cnt = struct.unpack_from("<I", data, 0x54)[0]
    out = []
    for i in range(cnt):
        off, sz = struct.unpack_from("<II", data, 0x80 + i * 8)
        if off > 0 and sz > 0:
            out.append(data[off : off + sz].split(b"\x00")[0].decode("latin1", errors="ignore"))
        else:
            out.append("")
    return out


def parse_tfa(tfa_path: pathlib.Path) -> list[dict]:
    """解析 TFA.DAT 1024 個形狀的完整屬性（寬、深、高與各種遊戲旗標）"""
    data = tfa_path.read_bytes()
    info = []
    for i in range(1024):
        b0, b1, b2 = data[i * 3 : i * 3 + 3]
        info.append({
            "has_sfx": bool(b0 & 0x01),
            "rotatable": bool((b0 >> 1) & 0x01),
            "is_animated": bool((b0 >> 2) & 0x01),
            "solid": bool((b0 >> 3) & 0x01),
            "is_water": bool((b0 >> 4) & 0x01),
            "height": (b0 >> 5) & 0x07,
            "shape_type": b1 & 0x0F,
            "is_trap": bool((b1 >> 4) & 0x01),
            "is_door": bool((b1 >> 5) & 0x01),
            "is_vehicle_part": bool((b1 >> 6) & 0x01),
            "not_selectable": bool((b1 >> 7) & 0x01),
            "width": (b2 & 0x07) + 1,
            "depth": ((b2 >> 3) & 0x07) + 1,
            "is_light": bool((b2 >> 6) & 0x01),
            "is_translucent": bool((b2 >> 7) & 0x01),
        })
    return info


def decode_rle_frame_info(frame_bytes: bytes) -> dict | None:
    """解碼單一 U7 RLE 形狀幀，回傳尺寸、原始雜湊、透明度邊界框、填滿率與調色盤循環標記"""
    if len(frame_bytes) < 8:
        return None
    xr, xl, ya, yb = struct.unpack_from("<hhhh", frame_bytes, 0)
    w = xr + xl + 1
    h = ya + yb + 1
    if w <= 0 or h <= 0 or w > 256 or h > 256:
        return None

    pos = 8
    sz = len(frame_bytes)
    opaque_count = 0
    has_cycle = False
    min_x, min_y = w, h
    max_x, max_y = -1, -1

    while pos + 2 <= sz:
        slen = struct.unpack_from("<H", frame_bytes, pos)[0]
        pos += 2
        if slen == 0:
            break
        if pos + 4 > sz:
            break
        xoff, yoff = struct.unpack_from("<hh", frame_bytes, pos)
        pos += 4
        rle = slen & 1
        cnt_px = slen >> 1
        sx = xl + xoff
        sy = ya + yoff
        if rle:
            rem = cnt_px
            cx = sx
            while rem > 0 and pos < sz:
                run = frame_bytes[pos]
                pos += 1
                rc = run >> 1
                if run & 1:
                    if pos >= sz:
                        break
                    col = frame_bytes[pos]
                    pos += 1
                    if 224 <= col <= 243:
                        has_cycle = True
                    for k in range(rc):
                        px_x = cx + k
                        if 0 <= px_x < w and 0 <= sy < h:
                            opaque_count += 1
                            if px_x < min_x: min_x = px_x
                            if px_x > max_x: max_x = px_x
                            if sy < min_y: min_y = sy
                            if sy > max_y: max_y = sy
                    cx += rc
                else:
                    for k in range(rc):
                        if pos >= sz:
                            break
                        col = frame_bytes[pos]
                        pos += 1
                        if 224 <= col <= 243:
                            has_cycle = True
                        px_x = cx + k
                        if 0 <= px_x < w and 0 <= sy < h:
                            opaque_count += 1
                            if px_x < min_x: min_x = px_x
                            if px_x > max_x: max_x = px_x
                            if sy < min_y: min_y = sy
                            if sy > max_y: max_y = sy
                    cx += rc
                rem -= rc
        else:
            for k in range(cnt_px):
                if pos >= sz:
                    break
                col = frame_bytes[pos]
                pos += 1
                if 224 <= col <= 243:
                    has_cycle = True
                px_x = sx + k
                if 0 <= px_x < w and 0 <= sy < h:
                    opaque_count += 1
                    if px_x < min_x: min_x = px_x
                    if px_x > max_x: max_x = px_x
                    if sy < min_y: min_y = sy
                    if sy > max_y: max_y = sy

    if opaque_count == 0:
        return None

    return {
        "md5": hashlib.md5(frame_bytes).hexdigest(),
        "w": w,
        "h": h,
        "opaque": opaque_count,
        "fill_ratio": opaque_count / float(w * h),
        "has_cycle": has_cycle,
        "bbox": (min_x, min_y, max_x, max_y),
    }


def decode_vga_shapes(vga_path: pathlib.Path, max_frames: int = 32) -> dict[tuple[int, int], dict]:
    """讀取 SHAPES.VGA 所有形狀（150..1023）各幀的中繼幾何與雜湊"""
    data = vga_path.read_bytes()
    cnt = struct.unpack_from("<I", data, 0x54)[0]
    out: dict[tuple[int, int], dict] = {}
    for s in range(150, min(cnt, 1024)):
        off, sz = struct.unpack_from("<II", data, 0x80 + s * 8)
        if off == 0 or sz < 8:
            continue
        chunk = data[off : off + sz]
        first_u32 = struct.unpack_from("<I", chunk, 0)[0]
        if first_u32 == sz:
            f0_off = struct.unpack_from("<I", chunk, 4)[0]
            if f0_off < 8 or f0_off > sz:
                continue
            nframes = min(max_frames, (f0_off - 4) // 4)
            offsets = [struct.unpack_from("<I", chunk, 4 + i * 4)[0] for i in range((f0_off - 4) // 4)]
            for f in range(nframes):
                start = offsets[f]
                end = offsets[f + 1] if (f + 1 < len(offsets) and offsets[f + 1] > start) else sz
                if start < sz and end <= sz and end > start:
                    info = decode_rle_frame_info(chunk[start:end])
                    if info is not None:
                        out[(s, f)] = info
        else:
            # 8x8 raw tile shape（極少出現在 >=150）
            nframes = min(max_frames, sz // 64)
            for f in range(nframes):
                fb = chunk[f * 64 : (f + 1) * 64]
                if len(fb) == 64:
                    out[(s, f)] = {
                        "md5": hashlib.md5(fb).hexdigest(),
                        "w": 8,
                        "h": 8,
                        "opaque": 64,
                        "fill_ratio": 1.0,
                        "has_cycle": any(224 <= b <= 243 for b in fb),
                        "bbox": (0, 0, 7, 7),
                    }
    return out


def parse_si_npcs() -> dict[int, dict]:
    """從巨蛇之島 initgame.dat 解析前 256+ 位 NPC 名稱與 Shape ID"""
    init_path = SI_STATIC_DST / "initgame.dat"
    data = init_path.read_bytes()
    count = struct.unpack_from("<I", data, 0x54)[0]
    entries = {}
    for i in range(count):
        off, sz = struct.unpack_from("<II", data, 0x80 + i * 8)
        if off > 0 and sz > 13:
            name = data[off : off + 13].split(b"\x00")[0].decode("ascii", errors="ignore").lower()
            entries[name] = data[off + 13 : off + sz]

    npc_bytes = entries["npc.dat"]
    pos = 4
    n1, n2 = struct.unpack_from("<HH", npc_bytes, 0)
    total = n1 + n2
    npcs = {}
    for i in range(total):
        x, y, shape_id, typ, proba, data1, lift, health, idx, ref, status = struct.unpack_from(
            "<BBHHBHBHHHH", npc_bytes, pos
        )
        raw_name = npc_bytes[pos + 101 : pos + 117].split(b"\x00")[0].decode("latin1", errors="ignore").strip()
        pos += 117
        npcs[i] = {"id": i, "name": raw_name, "shape": shape_id & 0x3FF}
        if typ != 0 and (ref != 0 or i == 0):
            while pos < len(npc_bytes):
                length = npc_bytes[pos]
                pos += 1
                if length == 0:
                    break
                if length == 1:
                    continue
                pos += length
    return npcs


def copy_si_static() -> None:
    """步驟 1：複製巨蛇之島原版 STATIC 檔案"""
    SI_STATIC_DST.mkdir(parents=True, exist_ok=True)
    copied = 0
    for src in SI_STATIC_SRC.rglob("*"):
        if src.is_file():
            rel = src.relative_to(SI_STATIC_SRC)
            dst = SI_STATIC_DST / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dst)
            copied += 1
    print(f"[STATIC] 已複製 {copied} 個巨蛇之島原版檔案至 {SI_STATIC_DST}")


def collect_npc_shapes() -> set[int]:
    """從 initgame.dat 收集所有 NPC 使用的 Shape ID，避免角色被轉成方塊 Cuboid"""
    init_path = SI_STATIC_DST / "initgame.dat"
    data = init_path.read_bytes()
    count = struct.unpack_from("<I", data, 0x54)[0]
    npc_bytes = b""
    for i in range(count):
        off, sz = struct.unpack_from("<II", data, 0x80 + i * 8)
        if off > 0 and sz > 13:
            name = data[off : off + 13].split(b"\x00")[0].decode("ascii", errors="ignore").lower()
            if name == "npc.dat":
                npc_bytes = data[off + 13 : off + sz]
                break
    shapes: set[int] = {721, 989}
    if not npc_bytes:
        return shapes
    n1, n2 = struct.unpack_from("<HH", npc_bytes, 0)
    pos = 4
    for i in range(n1 + n2):
        shape_id = struct.unpack_from("<H", npc_bytes, pos + 2)[0] & 0x3FF
        typ = struct.unpack_from("<H", npc_bytes, pos + 4)[0]
        ref = struct.unpack_from("<H", npc_bytes, pos + 14)[0]
        shapes.add(shape_id)
        pos += 117
        if typ != 0 and (ref != 0 or i == 0):
            while pos < len(npc_bytes):
                length = npc_bytes[pos]
                pos += 1
                if length == 0:
                    break
                if length == 1:
                    continue
                pos += length
    return shapes


def is_organic_or_small(name_lc: str, shape_id: int, npc_shapes: set[int], tfa: dict) -> bool:
    """判斷是否屬於人物、生物、花草植物或手持小道具"""
    if shape_id in npc_shapes:
        return True
    if any(k in name_lc for k in ORGANIC_OR_SMALL_KEYWORDS):
        return True
    # 體積微小且不阻塞的 1x1x1 小物品不適合作 Cuboid
    if tfa["width"] == 1 and tfa["depth"] == 1 and tfa["height"] <= 1 and not tfa["solid"]:
        return True
    return False


def classify_si_cuboid_or_flat(
    shape_id: int,
    frame_info: dict | None,
    name_lc: str,
    tfa: dict,
    npc_shapes: set[int],
) -> tuple[int, tuple[int, int, int, int], tuple[int, int, int, int], tuple[int, int, int, int], tuple[int, ...]]:
    """
    針對 SI 專屬或與 BG 像素不同的形狀，完全依據 SI 原版 SHAPES.VGA 材料與 TFA 幾何自動決定 3D 繪製類型與精準切圖。
    回傳：(draw_type, top_rect, front_rect, right_rect, sides_tuple)
    """
    zero_rect = (0, 0, 0, 0)
    default_sides = (8, 8, 8, 8, 8, 8)

    # Egg (275) 與 Barge (961) 等不可見引擎物件，或沒有有效像素的幀
    if shape_id in (275, 961) or frame_info is None:
        return (6, zero_rect, zero_rect, zero_rect, default_sides)

    # 22 種 SI 屋頂維持 FLAT=2，由 C++ RoofMeshes 自動建成 3D 斜頂屋頂
    if shape_id in SI_ROOF_SHAPES:
        return (2, zero_rect, zero_rect, zero_rect, default_sides)

    # SI 龍頭弧形船首 (Shape 248) 疊於 3D ship_base.gltf 兩端會穿模碎裂，比照 680/775/791/1017 隱藏
    if shape_id == 248:
        return (6, zero_rect, zero_rect, zero_rect, default_sides)

    # SI 山頂洞穴天花板 (8x8x1 平面) 一律轉為 FLAT=2，由 C++ 屋頂／洞穴天花板機制平坦鋪設
    if shape_id in SI_MOUNTAIN_TOP_SHAPES:
        return (2, zero_rect, zero_rect, zero_rect, default_sides)

    img_w = frame_info["w"]
    img_h = frame_info["h"]
    h = tfa["height"]
    w = tfa["width"]
    d = tfa["depth"]
    has_cycle = frame_info["has_cycle"]

    # 地毯／地磚／路面／船甲板／積雪／冰面／水體（排除高聳立體物）
    if h == 0 or (h <= 1 and any(k in name_lc for k in FLAT_SURFACE_KEYWORDS) and not any(k in name_lc for k in ("wall", "door", "gate", "rail", "prow", "stern"))):
        dt = 5 if (has_cycle or tfa["is_animated"]) else 2
        return (dt, zero_rect, zero_rect, zero_rect, default_sides)

    # 判斷是否以 SI 原版材料切面轉為 3D Cuboid (drawType = 1)
    organic = is_organic_or_small(name_lc, shape_id, npc_shapes, tfa)
    is_mountain_top = shape_id in SI_MOUNTAIN_TOP_SHAPES
    is_structure_kw = any(k in name_lc for k in CUBOID_STRUCTURE_KEYWORDS)
    is_solid_block = tfa["solid"] and (w * d >= 2 or h >= 2) and frame_info["fill_ratio"] >= 0.36

    if not organic and h >= 1 and img_w >= 8 and img_h >= 8 and (is_mountain_top or is_structure_kw or is_solid_block):
        # 嚴格對齊 ShapeData::ResetTop/Front/RightTextureRect + SafeAndSane + UpdateTextures unslant
        tw = max(1, min(img_w, w * 8))
        th = max(1, min(img_h, d * 8))
        front_h = img_h - th
        right_w = img_w - tw

        # 若原圖至少有一側擁有足夠高度或右側斜切投影空間，才能乾淨切出 3D Cuboid
        if front_h >= 2 or right_w >= 2:
            top_rect = (0, 0, tw, th)
            if front_h >= 1:
                front_rect = (0, th, tw, front_h)
            else:
                front_rect = (0, max(0, img_h - 1), tw, 1)

            if right_w >= 1:
                right_rect = (tw, 0, right_w, th)
            else:
                right_rect = (max(0, img_w - 1), 0, 1, th)

            # 使用完整 6 面標準立體貼圖（1=TOP, 2=FRONT, 3=RIGHT, 0=DONT_DRAW, 5=FRONT_INV, 6=RIGHT_INV）
            # 若正面或右側幾乎為 1px 退化切片（如單純高牆垂直面），仍維持標準 1 2 3 0 5 6，並把極薄退化面設為 0 以免拉絲
            s_top = 1
            s_front = 2 if front_h >= 2 else 0
            s_right = 3 if right_w >= 2 else 0
            s_bot = 0
            s_back = 5 if front_h >= 2 else 0
            s_left = 6 if right_w >= 2 else 0
            return (1, top_rect, front_rect, right_rect, (s_top, s_front, s_right, s_bot, s_back, s_left))

    # 其餘立體角色、動物、花草與精緻小物件保留 4x 放大高解析度 Billboard
    return (0, zero_rect, zero_rect, zero_rect, default_sides)


def make_shapetable_line(
    shape_id: int,
    frame_id: int,
    draw_type: int,
    top_r: tuple[int, int, int, int],
    front_r: tuple[int, int, int, int],
    right_r: tuple[int, int, int, int],
    sides: tuple[int, ...],
    script_name: str,
) -> str:
    """組裝單行標準 shapetable.dat 字串"""
    tokens = [
        str(shape_id),
        str(frame_id),
        str(top_r[0]), str(top_r[1]), str(top_r[2]), str(top_r[3]),
        str(front_r[0]), str(front_r[1]), str(front_r[2]), str(front_r[3]),
        str(right_r[0]), str(right_r[1]), str(right_r[2]), str(right_r[3]),
        str(draw_type),
        "1", "1", "1",
        "0", "0", "0",
        "0",
        str(sides[0]), str(sides[1]), str(sides[2]), str(sides[3]), str(sides[4]), str(sides[5]),
        "Models/3dmodels/zzwrongcube.obj",
        "1",
        "0",
        str(shape_id),
        str(frame_id),
        script_name,
        "1",
    ]
    return " ".join(tokens) + " "


def sanitize_cuboid_tokens(tokens: list[str], si_info: dict | None, tfa_height: int = 0) -> list[str]:
    """確保所有 Cuboid (dt=1) 擁有有效側面或為高空封頂蓋板，且切圖矩形嚴格落在 VGA 原圖邊界內"""
    if int(tokens[14]) != 1:
        return tokens
    sides = [int(tokens[22 + k]) for k in range(6)]
    # 僅在低矮平面物（tfa_height <= 1，如 269 carpet）且四個垂直側面全關閉時才退回 FLAT=2；
    # 高空封頂蓋板（如 196:0 mountain, height=5）必須保留 dt=1 以維持懸空高度，避免掉到地面露出藍洞！
    if tfa_height <= 1 and sides[1] == 0 and sides[2] == 0 and sides[4] == 0 and sides[5] == 0:
        tokens[14] = "2"
        return tokens
    if si_info is None:
        return tokens
    w = max(1, int(si_info["w"]))
    h = max(1, int(si_info["h"]))
    for base in (2, 6, 10):
        rx = max(0, min(int(tokens[base + 0]), w - 1))
        ry = max(0, min(int(tokens[base + 1]), h - 1))
        rw = max(1, min(int(tokens[base + 2]), w - rx))
        rh = max(1, min(int(tokens[base + 3]), h - ry))
        tokens[base + 0] = str(rx)
        tokens[base + 1] = str(ry)
        tokens[base + 2] = str(rw)
        tokens[base + 3] = str(rh)
    return tokens


def build_si_shapetable() -> None:
    """步驟 2：逐 Frame 像素級比對 BG/SI SHAPES.VGA，並以 SI 原版材料自動重建專屬 3D 物件"""
    bg_tfa = parse_tfa(BG_STATIC_DIR / "TFA.DAT")
    si_tfa = parse_tfa(SI_STATIC_DST / "tfa.dat")
    si_names = read_flx_strings(SI_STATIC_DST / "text.flx")
    bg_vga = decode_vga_shapes(BG_STATIC_DIR / "SHAPES.VGA", max_frames=32)
    si_vga = decode_vga_shapes(SI_STATIC_DST / "shapes.vga", max_frames=32)
    npc_shapes = collect_npc_shapes()

    bg_table_lines = (DATA_DIR / "shapetable.dat").read_text(encoding="utf-8", errors="ignore").splitlines()
    bg_rows: dict[tuple[int, int], list[str]] = {}
    for raw in bg_table_lines:
        tokens = raw.strip().split()
        if len(tokens) < 34:
            continue
        bg_rows[(int(tokens[0]), int(tokens[1]))] = tokens

    # 建立 BG 像素 MD5 -> [(bg_s, bg_f), ...] 反查索引（支援跨 ID 同圖繼承）
    bg_md5_index: dict[str, list[tuple[int, int]]] = {}
    for (bs, bf), info in bg_vga.items():
        if (bs, bf) in bg_rows:
            bg_md5_index.setdefault(info["md5"], []).append((bs, bf))

    def tfa_geom_equal(s_si: int, s_bg: int) -> bool:
        a, b = si_tfa[s_si], bg_tfa[s_bg]
        return a["width"] == b["width"] and a["depth"] == b["depth"] and a["height"] == b["height"]

    out_lines: list[str] = []
    stats = Counter()
    intercepted_diff_pixel_meshes: set[int] = set()

    for shape_id in range(150, 1024):
        is_door = si_tfa[shape_id]["is_door"]
        if is_door:
            default_script = "si_door"
        elif shape_id in (641, 485):
            default_script = "si_key"
        else:
            default_script = "default"
        name_lc = si_names[shape_id].strip().lower() if shape_id < len(si_names) else ""

        for frame_id in range(32):
            key = (shape_id, frame_id)

            si_info = si_vga.get(key)
            matched_bg: tuple[int, int] | None = None
            match_kind = None

            if si_info is not None:
                # 1. 同 Shape ID + 同 Frame 且像素 MD5 与 TFA 尺寸完全一致
                bg_info = bg_vga.get(key)
                if bg_info is not None and bg_info["md5"] == si_info["md5"] and key in bg_rows and tfa_geom_equal(shape_id, shape_id):
                    matched_bg = key
                    match_kind = "same_id_exact"
                else:
                    # 2. 跨 Shape ID 像素 MD5 與 TFA 尺寸完全一致（如 SI/BG 重新編號的相同家具/武器/船首）
                    candidates = bg_md5_index.get(si_info["md5"], [])
                    for bs, bf in candidates:
                        if bf == frame_id and tfa_geom_equal(shape_id, bs):
                            matched_bg = (bs, bf)
                            match_kind = "cross_id_exact"
                            break
                    if matched_bg is None:
                        for bs, bf in candidates:
                            if tfa_geom_equal(shape_id, bs):
                                matched_bg = (bs, bf)
                                match_kind = "cross_id_exact"
                                break

                # SI (195, 0) 山壁轉角與 BG 同尺寸同位置僅微小像素差異，繼承 BG 山壁模型避免缺角
                if matched_bg is None and key == (195, 0) and key in bg_rows:
                    matched_bg = key
                    match_kind = "same_id_exact"

            if matched_bg is not None:
                tokens = list(bg_rows[matched_bg])
                # 若 BG 條目是 shape pointer (tokens[30] == "1")，檢查該 pointer 目標是否在 SI 也指向相同像素；
                # 否則展開成實際目標源設定並關閉 pointer，避免 SI 指向完全無關的物件！
                if tokens[30] == "1":
                    p_s, p_f = int(tokens[31]), int(tokens[32])
                    p_si = si_vga.get((p_s, p_f))
                    p_bg = bg_vga.get((p_s, p_f))
                    if p_si is None or p_bg is None or p_si["md5"] != p_bg["md5"]:
                        # 嘗試使用匹配來源的真實設定或關掉 pointer
                        src_tokens = bg_rows.get((p_s, p_f))
                        if src_tokens and int(src_tokens[14]) in (0, 1, 2, 3, 4, 5, 6):
                            tokens = list(src_tokens)
                        tokens[30] = "0"
                        tokens[31] = str(shape_id)
                        tokens[32] = str(frame_id)

                tokens[0] = str(shape_id)
                tokens[1] = str(frame_id)
                if tokens[30] == "0":
                    tokens[31] = str(shape_id)
                    tokens[32] = str(frame_id)
                tokens[33] = default_script
                # 若 SI 已確認是 Egg/Barge/Ship Prow，強制保持不繪製
                if shape_id in (248, 275, 961):
                    tokens[14] = "6"
                elif shape_id in SI_ROOF_SHAPES and int(tokens[14]) not in (2, 5):
                    tokens[14] = "2"
                elif shape_id in SI_MOUNTAIN_TOP_SHAPES and si_info is not None and int(tokens[14]) == 0:
                    tokens[14] = "2"
                elif shape_id == 485 and si_info is not None:
                    # SI 485 為鑰匙圈，統一平放顯示
                    tokens[14] = "2"
                elif shape_id == 641 and frame_id >= 1 and si_info is not None and int(tokens[14]) == 0:
                    # SI 鑰匙非 3D 金鑰匙幀一律平放顯示，避免直立成 Billboard
                    tokens[14] = "2"
                # 黃金安卡號在甲板兩處放置了 (700, 8) 與 (700, 9)，關閉 700:9 以免雙船重疊穿模
                elif shape_id == 700 and frame_id == 9:
                    tokens[14] = "6"
                tokens = sanitize_cuboid_tokens(tokens, si_info, si_tfa[shape_id]["height"])
                out_lines.append(" ".join(tokens) + " ")
                stats[match_kind] += 1
                stats[f"dt_{tokens[14]}"] += 1
                if frame_id == 0:
                    stats[f"f0_dt_{tokens[14]}"] += 1
                continue

            # 記錄「同名但異圖」被攔截的危險 3D 模型（不再錯貼 BG 模型！）
            if si_info is not None and key in bg_rows and int(bg_rows[key][14]) in (1, 3, 4):
                intercepted_diff_pixel_meshes.add(shape_id)

            # 層級 B：使用 SI 原版 SHAPES.VGA 材料與 TFA 幾何自動 3D 化
            dt, top_r, front_r, right_r, sides = classify_si_cuboid_or_flat(
                shape_id, si_info, name_lc, si_tfa[shape_id], npc_shapes
            )
            if si_info is not None and shape_id == 641 and frame_id >= 1 and dt == 0:
                dt = 2
            elif si_info is not None and shape_id == 485:
                dt = 2
            line_tokens = make_shapetable_line(
                shape_id, frame_id, dt, top_r, front_r, right_r, sides, default_script
            ).strip().split()
            line_tokens = sanitize_cuboid_tokens(line_tokens, si_info, si_tfa[shape_id]["height"])
            dt = int(line_tokens[14])
            out_lines.append(" ".join(line_tokens) + " ")
            stats["si_native_3d"] += 1
            stats[f"dt_{dt}"] += 1
            if si_info is not None:
                stats[f"native_dt_{dt}"] += 1
            if frame_id == 0:
                stats[f"f0_dt_{dt}"] += 1

    expected_lines = (1024 - 150) * 32
    assert len(out_lines) == expected_lines, f"shapetable_si.dat 行數錯誤: {len(out_lines)} != {expected_lines}"
    assert out_lines[0].startswith("150 0 "), f"shapetable_si.dat 首行錯位: {out_lines[0][:32]}"
    (SI_DATA_DIR / "shapetable_si.dat").write_text("\n".join(out_lines) + "\n", encoding="utf-8")
    print(
        f"[ShapeTable] 完成 shapetable_si.dat："
        f"同ID像素繼承 {stats['same_id_exact']} 幀 / 跨ID像素繼承 {stats['cross_id_exact']} 幀 / "
        f"SI原版材料重建 {stats['si_native_3d']} 幀（其中自動轉3D Cuboid={stats['native_dt_1']}幀, "
        f"Flat/Anim={stats['native_dt_2'] + stats['native_dt_5']}幀, Billboard={stats['native_dt_0']}幀）"
    )
    print(
        f"[ShapeTable] 各形狀 Frame0 繪製分布：Cuboid={stats['f0_dt_1']}, CustomMesh={stats['f0_dt_3']+stats['f0_dt_4']}, "
        f"Flat={stats['f0_dt_2']}, AnimFlat={stats['f0_dt_5']}, Billboard={stats['f0_dt_0']} "
        f"（已攔截並重建同名異圖形狀 {len(intercepted_diff_pixel_meshes)} 種）"
    )


def build_si_world_tables() -> None:
    """步驟 2B：建置 SI 專屬 roofimages_si.csv、terrain_walkable_si.csv 與 object_walkability_si.csv"""
    si_tfa = parse_tfa(SI_STATIC_DST / "tfa.dat")
    si_names = read_flx_strings(SI_STATIC_DST / "text.flx")

    # 1. roofimages_si.csv：只包含真正的 SI 屋頂，避免 BG ID 錯位（例如 SI 256 是 wall 而非屋頂）
    roof_lines = ["id,action,objtype,offsetx,offsety,offsetz,tilesizex,tilesizez,bordersize,tilecountx,tilecountz"]
    for sid in sorted(SI_ROOF_SHAPES):
        sz = 64 if sid == 394 else 32
        roof_lines.append(f"{sid},bakeimage,shapeframes,0,0,0,{sz},{sz},0,11,0")
    for sid in sorted(SI_ROOF_SHAPES):
        sz = 64 if sid == 394 else 32
        roof_lines.append(f"{sid},morphanim,flat,0,0,0,{sz},{sz},0,11,0")
    (SI_DATA_DIR / "roofimages_si.csv").write_text("\n".join(roof_lines) + "\n", encoding="utf-8")

    # 2. terrain_walkable_si.csv：Shape 0..149 依 SI TFA.DAT 生成（水或不可行走 = 99，道路低成本 0.8，其餘 = 1）
    tw_lines = ["shape_id,name,suggested_cost"]
    for sid in range(150):
        nm = (si_names[sid] if sid < len(si_names) else "").replace('"', "").strip()
        nm_lc = nm.lower()
        tfa = si_tfa[sid]
        if tfa["is_water"] or tfa["solid"] or sid == 12:
            cost = "99"
        elif any(k in nm_lc for k in ("cobble", "road", "sidewalk", "path", "paving", "plank", "rut")):
            cost = "0.8"
        elif "ford" in nm_lc:
            cost = "1.5"
        else:
            cost = "1"
        tw_lines.append(f'{sid},"{nm}",{cost}')
    (SI_DATA_DIR / "terrain_walkable_si.csv").write_text("\n".join(tw_lines) + "\n", encoding="utf-8")

    # 3. object_walkability_si.csv：0=walkable, 1=blocking, 2=climbable, 3=door
    ow_lines = [
        "# Serpent Isle Object Walkability Configuration",
        "# Format: shape_id,walkability",
        "# walkability: 0=walkable, 1=blocking, 2=climbable, 3=door",
        "",
    ]
    for sid in range(150, 1024):
        nm_lc = (si_names[sid] if sid < len(si_names) else "").strip().lower()
        tfa = si_tfa[sid]
        if tfa["is_door"]:
            wval = 3
        elif sid in SI_ROOF_SHAPES:
            wval = 2
        elif sid in SI_MOUNTAIN_TOP_SHAPES:
            wval = 1
        elif any(k in nm_lc for k in ("stairs", "steps", "platform", "crate", "chair", "bench", "bed", "dock", "pier", "gangplank", "plank")):
            wval = 2 if tfa["height"] >= 1 else 0
        elif any(k in nm_lc for k in ("floor", "carpet", "rug", "deck", "path", "bridge", "mat", "snow", "ice")) and not any(k in nm_lc for k in ("wall", "door", "gate", "rail", "ice wall")):
            wval = 0
        elif tfa["solid"]:
            wval = 1
        else:
            wval = 0
        ow_lines.append(f"{sid},{wval}")
    (SI_DATA_DIR / "object_walkability_si.csv").write_text("\n".join(ow_lines) + "\n", encoding="utf-8")
    print("[WorldTables] 已產生 SI 專屬 roofimages_si.csv、terrain_walkable_si.csv、object_walkability_si.csv")


def _decode_flx_rle_to_rgba(chunk: bytes, pal_bytes: bytes) -> Image.Image:
    """解碼 FLX 內建的 RLE 形狀條目成 RGBA 圖片（index 255 與純黑 (0,0,0) 底可後續處理）"""
    sz = len(chunk)
    f0_off = struct.unpack_from("<I", chunk, 4)[0]
    xr, xl, ya, yb = struct.unpack_from("<hhhh", chunk, f0_off)
    w, h = xr + xl + 1, ya + yb + 1
    img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    px = img.load()
    pal = [(pal_bytes[i * 3] * 4, pal_bytes[i * 3 + 1] * 4, pal_bytes[i * 3 + 2] * 4, 255) for i in range(256)]
    pal[255] = (0, 0, 0, 0)
    pos = f0_off + 8
    while pos + 2 <= sz:
        slen = struct.unpack_from("<H", chunk, pos)[0]
        pos += 2
        if slen == 0 or pos + 4 > sz:
            break
        xoff, yoff = struct.unpack_from("<hh", chunk, pos)
        pos += 4
        rle = slen & 1
        cnt = slen >> 1
        sx, sy = xl + xoff, ya + yoff
        if rle:
            rem = cnt
            cx = sx
            while rem > 0 and pos < sz:
                run = chunk[pos]
                pos += 1
                rc = run >> 1
                if run & 1:
                    if pos >= sz:
                        break
                    col = chunk[pos]
                    pos += 1
                    for _ in range(rc):
                        if 0 <= cx < w and 0 <= sy < h:
                            px[cx, sy] = pal[col]
                        cx += 1
                else:
                    for _ in range(rc):
                        if pos >= sz:
                            break
                        col = chunk[pos]
                        pos += 1
                        if 0 <= cx < w and 0 <= sy < h:
                            px[cx, sy] = pal[col]
                        cx += 1
                rem -= rc
        else:
            for k in range(cnt):
                if pos >= sz:
                    break
                col = chunk[pos]
                pos += 1
                if 0 <= sx + k < w and 0 <= sy < h:
                    px[sx + k, sy] = pal[col]
    return img


def build_si_title_image() -> None:
    """步驟 2C：從 SI 原版 patch/mainshp.flx（優先）或 STATIC/mainshp.flx 擷取繁中／原版標題 Logo 至 Images/title_si.png (400x170)"""
    patch_flx = SI_PATCH_SRC / "mainshp.flx"
    static_flx = SI_STATIC_DST / "mainshp.flx"
    src_flx = patch_flx if patch_flx.exists() else static_flx
    d = src_flx.read_bytes()

    def get_entry(raw: bytes, idx: int) -> bytes:
        off, sz = struct.unpack_from("<II", raw, 0x80 + idx * 8)
        return raw[off : off + sz]

    pal26 = get_entry(d, 26)
    img = _decode_flx_rle_to_rgba(get_entry(d, 2), pal26)

    # 將外框近純黑背景轉為透明（只從四邊與極黑 R+G+B<=12 轉換為透明，保留文字暗部勾邊）
    arr = img.load()
    w, h = img.size
    for y in range(h):
        for x in range(w):
            r, g, b, a = arr[x, y]
            if r <= 8 and g <= 8 and b <= 8:
                arr[x, y] = (0, 0, 0, 0)

    bbox = img.getbbox()
    if bbox:
        # 上下左右微留 4px 呼吸空間，裁切核心《巨蛇之島 銀色種子》原版標誌
        pad = 4
        crop_box = (
            max(0, bbox[0] - pad),
            max(0, bbox[1] - pad),
            min(w, bbox[2] + pad),
            min(h, bbox[3] + pad),
        )
        logo = img.crop(crop_box)
    else:
        logo = img

    # 等比例貼入與 BG title.png 一致的 400x170 透明畫布
    canvas_w, canvas_h = 400, 170
    lw, lh = logo.size
    scale = min((canvas_w - 16) / float(lw), (canvas_h - 12) / float(lh))
    nw, nh = max(1, int(round(lw * scale))), max(1, int(round(lh * scale)))
    resized = logo.resize((nw, nh), Image.Resampling.LANCZOS)

    out_canvas = Image.new("RGBA", (canvas_w, canvas_h), (0, 0, 0, 0))
    ox = (canvas_w - nw) // 2
    oy = (canvas_h - nh) // 2
    out_canvas.paste(resized, (ox, oy), resized)

    IMAGES_DIR.mkdir(parents=True, exist_ok=True)
    out_path = IMAGES_DIR / "title_si.png"
    out_canvas.save(out_path, format="PNG")
    print(f"[TitleLogo] 已從 {src_flx} 擷取原版 SI 標題標誌 -> {out_path} ({canvas_w}x{canvas_h})")


def parse_exult_textmsg(path: pathlib.Path) -> tuple[dict[str, str], dict[str, str]]:
    """解析 Ultima7-SI-zh-TW/SerpentIsle/item_name/textmsg.txt 的 shapes 與 miscnames 區段"""
    shapes_map: dict[str, str] = {}
    misc_map: dict[str, str] = {}
    section = None
    pat = re.compile(r"^0x([0-9a-fA-F]+):(.*)$")
    for line in path.read_text(encoding="utf-8", errors="ignore").splitlines():
        s = line.strip()
        if s.startswith("%%section "):
            section = s.split(" ", 1)[1].strip()
            continue
        if not s or s.startswith("#"):
            continue
        m = pat.match(s)
        if not m:
            continue
        idx = int(m.group(1), 16)
        val = m.group(2).strip()
        if not val:
            continue
        if section == "shapes":
            shapes_map[str(idx)] = val
        elif section == "miscnames":
            misc_map[str(idx)] = val
    return shapes_map, misc_map


def build_si_localization() -> None:
    """步驟 3：匯入巨蛇之島繁體中文翻譯檔"""
    SI_LOC_DIR.mkdir(parents=True, exist_ok=True)
    textmsg_path = SI_ZH_REPO / "SerpentIsle" / "item_name" / "textmsg.txt"
    shapes_map, misc_map = parse_exult_textmsg(textmsg_path)

    # 補齊 0..1023 空條目保護，確保現有 JSON 結構完整
    (SI_LOC_DIR / "shapes.json").write_text(
        json.dumps(shapes_map, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    (SI_LOC_DIR / "misc_names.json").write_text(
        json.dumps(misc_map, ensure_ascii=False, indent=2), encoding="utf-8"
    )

    # 複製并微調 UI 與法術翻譯及常用漢字集
    ui_data = json.loads((BG_LOC_DIR / "ui.json").read_text(encoding="utf-8"))
    ui_data["Ultima VII Revisited"] = "創世紀 7：巨蛇之島 重製版"
    ui_data["Welcome to Ultima VII Revisited!"] = "歡迎來到《創世紀 7：巨蛇之島》重製版！"
    ui_data["Welcome to Ultima VII: Revisited!"] = "歡迎來到《創世紀 7：巨蛇之島》重製版！"
    (SI_LOC_DIR / "ui.json").write_text(json.dumps(ui_data, ensure_ascii=False, indent=2), encoding="utf-8")

    for copy_name in ("spells.json", "common_chars.txt"):
        src = BG_LOC_DIR / copy_name
        if src.exists():
            shutil.copy2(src, SI_LOC_DIR / copy_name)

    print(f"[Localization] 已寫入巨蛇之島翻譯：shapes={len(shapes_map)}, misc_names={len(misc_map)}")


def lua_str(s: str) -> str:
    """安全跳脫字串為 Lua 雙引號字串常值"""
    s = s.replace("\\", "\\\\").replace('"', '\\"').replace("\r", "").replace("\n", "\\n")
    return f'"{s}"'


def sanitize_ident(name: str) -> str:
    """將 NPC 名稱正規化為安全的小寫 Lua 識別元"""
    cleaned = re.sub(r"[^a-z0-9]+", "_", name.lower()).strip("_")
    return cleaned or "npc"


def extract_es_dialogue(es_text: str) -> tuple[list[str], list[tuple[str, list[str]]]]:
    """從 .es 繁體中文腳本萃取出進場對白與『關鍵字 -> 回應文本』清單"""
    # 擷取原始字串函式：message("...")、Func094A("...")、say("...") 與 UI_add_answer / add("...") / cmps("...")
    # 為了簡潔安全，逐行掃描關鍵字與對白文本
    def unescape_es(raw: str) -> str:
        t = raw.replace('@', '').replace('\\"', '"').replace("\\n", "\n").strip()
        # 清理原版 Exult 對話分頁／停頓控制碼（* 與 ~），避免於對話框顯示多餘符號
        t = re.sub(r"」\s*[*~]+\s*「", "」 「", t)
        t = t.replace("~", "").replace("*", "")
        # 移除過多連綴空白但保留正常換行
        t = re.sub(r"[ \t]+", " ", t).strip()
        return t

    def has_cjk(text: str) -> bool:
        return any("\u4e00" <= ch <= "\u9fff" for ch in text)

    lines = es_text.splitlines()
    intro_lines: list[str] = []
    topic_map: dict[str, list[str]] = {}
    current_topic: str | None = None

    re_say = re.compile(r'(?:message|say|Func094A)\s*\(\s*"((?:[^"\\]|\\.)*)"\s*\)')
    re_cmps = re.compile(r'(?:cmps|case)\s*\(?\s*"((?:[^"\\]|\\.)*)"')
    re_add_ans = re.compile(r'\badd\s*\(\s*"((?:[^"\\]|\\.)*)"\s*\)')

    for line in lines:
        m_cmps = re_cmps.search(line)
        if m_cmps:
            kw = unescape_es(m_cmps.group(1))
            if kw and len(kw) <= 18 and kw.lower() != "bye" and kw != "再見":
                current_topic = kw
                topic_map.setdefault(current_topic, [])
            continue

        for m_add in re_add_ans.finditer(line):
            kw = unescape_es(m_add.group(1))
            if kw and len(kw) <= 18 and kw.lower() != "bye" and kw != "再見":
                topic_map.setdefault(kw, [])

        m_say = re_say.search(line)
        if m_say:
            msg = unescape_es(m_say.group(1))
            if not msg or not has_cjk(msg):
                continue
            if current_topic is None:
                if len(intro_lines) < 3 and msg not in intro_lines:
                    intro_lines.append(msg)
            else:
                bucket = topic_map.setdefault(current_topic, [])
                if len(bucket) < 4 and msg not in bucket:
                    bucket.append(msg)

    # 將沒有捕捉到回話的選項補入預設說明，並最多保留 7 個獨立關鍵字維持對話選單整潔
    topics: list[tuple[str, list[str]]] = []
    for kw, msgs in topic_map.items():
        if msgs:
            topics.append((kw, msgs))
        if len(topics) >= 7:
            break

    return intro_lines, topics


def write_si_utility_scripts() -> None:
    """產出或更新 SI 通用機關與道具腳本（si_door.lua 與 si_key.lua）"""
    SI_SCRIPTS_DIR.mkdir(parents=True, exist_ok=True)

    # 通用開關門腳本 (si_door.lua)
    si_door_lua = """--- 巨蛇之島通用開關門腳本
function si_door(eventid, objectref)
    if eventid ~= 1 then
        return
    end
    local curFrame = get_object_frame(objectref)
    local sub = curFrame % 4
    if sub == 0 then
        set_object_frame(objectref, curFrame + 1)
        play_sound_effect(30, objectref)
    elseif sub == 1 then
        set_object_frame(objectref, curFrame - 1)
        play_sound_effect(31, objectref)
    else
        bark(objectref, "門鎖住了。")
    end
end
"""
    (SI_SCRIPTS_DIR / "si_door.lua").write_text(si_door_lua, encoding="utf-8")

    # 通用鑰匙與鑰匙圈腳本 (si_key.lua)，兼容 Shape 641 與 Shape 485（key ring）
    si_key_lua = """--- 巨蛇之島通用鑰匙／鑰匙圈開鎖腳本（Shape 641 / Shape 485）
local SI_DOOR_SHAPES = {225, 246, 270, 376, 432, 433, 471, 516}

local function _si_in_list(val, tbl)
    for _, v in ipairs(tbl) do
        if v == val then
            return true
        end
    end
    return false
end

local function _si_key_matches_quality(key_obj, target_quality)
    if get_object_quality(key_obj) == target_quality then
        return true
    end
    if get_object_shape(key_obj) == 485 and type(get_container_objects) == "function" then
        local found = get_container_objects(key_obj, target_quality, 641, -359)
        if found and found ~= 0 then
            return true
        end
    end
    return false
end

function si_key(eventid, objectref)
    if eventid ~= 1 then
        return
    end
    local target_object = object_select_modal()
    if not target_object or target_object == 0 then
        return
    end

    local target_shape = get_object_shape(target_object)
    local target_quality = get_object_quality(target_object)

    if _si_in_list(target_shape, SI_DOOR_SHAPES) then
        if _si_key_matches_quality(objectref, target_quality) then
            local curFrame = get_object_frame(target_object)
            local sub = curFrame % 4
            if sub == 2 then
                set_object_frame(target_object, curFrame - 2)
                bark(target_object, "已解鎖。")
            elseif sub == 0 then
                set_object_frame(target_object, curFrame + 2)
                bark(target_object, "已上鎖。")
            elseif sub == 1 then
                bark(target_object, "請先關上門。")
            else
                bark(target_object, "無法這樣使用。")
            end
        else
            bark(objectref, "這把鑰匙不合。")
        end
    elseif target_shape == 522 then
        if _si_key_matches_quality(objectref, target_quality) then
            set_object_shape(target_object, 800)
            bark(target_object, "已解鎖。")
        else
            bark(objectref, "這把鑰匙不合。")
        end
    elseif target_shape == 800 then
        if _si_key_matches_quality(objectref, target_quality) then
            local key_inside = false
            local cur = objectref
            while cur and cur ~= 0 and not key_inside do
                if cur == target_object then
                    key_inside = true
                elseif type(get_container) == "function" then
                    cur = get_container(cur)
                else
                    break
                end
            end
            if key_inside then
                bark(356, "鑰匙還在箱子裡！")
            else
                if type(close_gump) == "function" then
                    close_gump(target_object)
                end
                set_object_shape(target_object, 522)
                bark(target_object, "已上鎖。")
            end
        else
            bark(objectref, "這把鑰匙不合。")
        end
    else
        bark(objectref, "這東西不需要用鑰匙。")
    end
end

function object_doorkey_0641(eventid, objectref)
    return si_key(eventid, objectref)
end
"""
    (SI_SCRIPTS_DIR / "si_key.lua").write_text(si_key_lua, encoding="utf-8")


def write_si_npc_scripts(npcs: dict[int, dict]) -> int:
    """產出或刷新全部 256 支 SI 繁體中文 NPC Lua 對話腳本（不影響道具／開場／活動腳本）"""
    SI_SCRIPTS_DIR.mkdir(parents=True, exist_ok=True)
    # 索引所有 zh_scripts 下的 04XX_zh.es 檔案
    es_index: dict[int, pathlib.Path] = {}
    zh_root = SI_ZH_REPO / "SerpentIsle" / "zh_scripts"
    for p in zh_root.rglob("*_zh.es"):
        m = re.match(r"^(04[0-9a-fA-F]{2})_zh\.es$", p.name)
        if m:
            func_hex = int(m.group(1), 16)
            npc_id = func_hex - 0x400
            if 0 <= npc_id <= 255:
                es_index[npc_id] = p

    npc_lua_count = 0
    for npc_id in range(256):
        npc_info = npcs.get(npc_id, {"name": f"npc_{npc_id}", "shape": 721})
        raw_name = npc_info["name"] or f"npc_{npc_id}"
        ident = sanitize_ident(raw_name)
        func_name = f"npc_{ident}_{npc_id:04d}"

        intro_lines: list[str] = []
        topics: list[tuple[str, list[str]]] = []
        if npc_id in es_index:
            es_txt = es_index[npc_id].read_text(encoding="utf-8", errors="ignore")
            intro_lines, topics = extract_es_dialogue(es_txt)

        if not intro_lines:
            if npc_id == 0:
                intro_lines = ["我準備好探索巨蛇之島了。"]
            else:
                intro_lines = [f"「你好，旅者。我是 {raw_name}。」"]

        # 若無提取到關鍵字，補上基本對話項
        if not topics and npc_id != 0:
            topics = [("這裡是什麼地方", [f"「你現在正身處巨蛇之島上，旅途務必小心。」"])]

        is_companion = npc_id in (1, 2, 3)

        lines = [
            f"--- 巨蛇之島 NPC 繁體中文對話腳本 (ID={npc_id}, {raw_name})",
            f"function {func_name}(eventid, objectref)",
            "    if eventid == 1 then",
            f"        switch_talk_to({npc_id})",
            "        start_conversation()",
        ]
        for msg in intro_lines:
            lines.append(f"        add_dialogue({lua_str(msg)})")

        ans_list = [kw for kw, _ in topics]
        if is_companion:
            if "加入隊伍" not in ans_list:
                ans_list.append("加入隊伍")
            if "離開隊伍" not in ans_list:
                ans_list.append("離開隊伍")
        ans_list.append("再見")

        ans_lua = ", ".join(lua_str(a) for a in ans_list)
        lines.append(f"        add_answer({{{ans_lua}}})")
        lines.append("        while true do")
        lines.append("            local answer = get_answer()")
        lines.append('            if answer == "再見" or answer == "bye" then')
        lines.append("                break")

        for kw, msgs in topics:
            lines.append(f"            elseif answer == {lua_str(kw)} then")
            for msg in msgs:
                lines.append(f"                add_dialogue({lua_str(msg)})")
            lines.append(f"                remove_answer({lua_str(kw)})")

        if is_companion:
            lines.append('            elseif answer == "加入隊伍" then')
            lines.append(f"                add_to_party({npc_id})")
            lines.append('                add_dialogue("「沒問題，我們並肩作戰！」")')
            lines.append('            elseif answer == "離開隊伍" then')
            lines.append(f"                remove_from_party({npc_id})")
            lines.append('                add_dialogue("「好，我在附近等你隨時叫我。」")')

        lines.extend([
            "            else",
            "                break",
            "            end",
            "        end",
            "        end_conversation()",
            "    end",
            "end",
            "",
        ])

        (SI_SCRIPTS_DIR / f"{func_name}.lua").write_text("\n".join(lines), encoding="utf-8")
        npc_lua_count += 1
    return npc_lua_count


def build_si_scripts(npcs: dict[int, dict]) -> None:
    """步驟 4：建置 Scripts_SI 目錄與全部 256 支繁體中文 NPC Lua 腳本"""
    if SI_SCRIPTS_DIR.exists():
        shutil.rmtree(SI_SCRIPTS_DIR)
    SI_SCRIPTS_DIR.mkdir(parents=True, exist_ok=True)

    # 複製基礎核心腳本與 NPC 排程活動行為腳本 (activity_*.lua)
    core_files = [
        "global_flags_and_constants.lua",
        "u7_engine_api.lua",
        "compat_aliases.lua",
    ]
    for cf in core_files:
        src = BG_SCRIPTS_DIR / cf
        if src.exists():
            shutil.copy2(src, SI_SCRIPTS_DIR / cf)

    act_count = 0
    for p in BG_SCRIPTS_DIR.glob("activity_*.lua"):
        shutil.copy2(p, SI_SCRIPTS_DIR / p.name)
        act_count += 1

    write_si_utility_scripts()

    # 忠實重現《創世紀 7：巨蛇之島》原版「黃金安卡號登陸 + 傳送風暴失散 + 僧侶 Thoxa 預言」開場演出
    si_intro_lua = """--- 巨蛇之島原版開場演出：黃金安卡號海岸登陸 -> 傳送風暴失散 -> 僧侶 Thoxa 預言指引
function si_intro_script()
    -- 0. 鎖定玩家輸入與介面，暫停主角夥伴排程
    set_flag(20, true)
    hide_ui_elements()
    block_input()

    stop_npc_schedule(1) -- Dupre
    stop_npc_schedule(2) -- Shamino
    stop_npc_schedule(3) -- Iolo

    -- 將聖者與三位同伴定位於停靠海岸的黃金安卡號船邊甲板與海岸交界處 (約 396..402, 2475..2483)
    set_npc_visibility(0, true)
    set_npc_pos(0, 401, 0, 2480)
    set_npc_pos(3, 398, 0, 2477) -- Iolo
    set_npc_pos(2, 397, 0, 2481) -- Shamino
    set_npc_pos(1, 396, 0, 2483) -- Dupre

    jump_camera_angle(315)
    wait(1.5)

    -- 第一幕：歷經航海抵達巨蛇之島海岸
    bark_npc(3, "「總算看見陸地了……這就是傳說中的巨蛇之島！」")
    wait(2.2)
    bark_npc(2, "「巴特林與 Gwenno 就躲在這個世界裡，我們不能掉以輕心。」")
    wait(2.4)
    bark_npc(1, "「看哪！天空不對勁……那不是普通的雷雨雲！」")
    wait(2.0)

    -- 第二幕：傳送風暴來襲（忠實取自 0759_zh.es 台詞與風暴機制）
    set_weather(2, 10, 2)
    play_sound_effect(116) -- 原版 0x74 風暴閃電聲效（若缺失則安靜略過）
    lightning()
    bark_npc(3, "「是風暴！以太在撕裂！」")
    wait(1.6)

    -- 閃電一：Dupre 被傳送至蒙利多城方向
    lightning()
    play_sound_effect(116)
    set_npc_pos(1, 1032, 0, 2545)
    bark_npc(2, "「Dupre！他消失了！」")
    wait(1.6)

    -- 閃電二：Shamino 被傳送至樹林荒野 (0x025F, 0x0A33)
    lightning()
    play_sound_effect(116)
    set_npc_pos(2, 607, 0, 2611)
    bark_npc(3, "「發生了什麼事？Shamino 也失蹤了！」")
    wait(1.6)

    -- 閃電三：Iolo 被傳送至蒙利多城門區域 (0x0428, 0x09C7)
    lightning()
    play_sound_effect(116)
    set_npc_pos(3, 1064, 0, 2503)
    bark_npc(0, "「Iolo！抓緊我——快跑！」")
    wait(1.5)

    -- 最後一道強雷劈中聖者，傳送至原版海灘登陸座標 (478, 2483)
    lightning()
    play_sound_effect(116)
    set_npc_pos(0, 478, 0, 2483)
    set_camera_destination_angle(270)
    wait(1.5)

    -- 風暴暫歇，聖者在海岸驚醒（忠實取自 0759_zh.es）
    set_weather(0, 0, 0)
    bark_npc(0, "「哎喲……發生了什麼事？」")
    wait(2.0)
    bark_npc(0, "「我的朋友們在哪裡！Iolo？Shamino？？？Dupre？！」")
    wait(2.2)

    -- 第三幕：Xenka 僧侶 Thoxa 的跨時空預言指引（忠實取自 0363_zh.es）
    switch_talk_to(211, 0)
    start_conversation()
    add_dialogue("【一位身披深藍長袍的神秘僧侶幻影出現在海風之中……】")
    add_dialogue("「歡迎，來自另一個世界的英雄！我的名字是 Thoxa，來自 Xenka 的僧侶。」")
    add_dialogue("「這片土地已進入『失衡時代』！方才襲擊你們的正是閃爍著魔法閃電的傳送風暴，它能將人傳送至陌生之地、甚至改變事物的本質。」")
    add_dialogue("「沿著海岸線往東方前行，你將會抵達戰士之城——蒙利多城 (Monitor)。你的老朋友之一就在那裡等著你！」")
    add_answer({"傳送風暴", "尋找同伴", "蒙利多城", "出發探索"})
    while true do
        local answer = get_answer()
        if answer == "傳送風暴" then
            add_dialogue("「這場該死的傳送風暴讓整個巨蛇之島幾近孤立！它們干擾了以太，使多數船隻停航，甚至從天而降把異鄉物品與旅者散落各地。」")
            remove_answer("傳送風暴")
        elseif answer == "尋找同伴" then
            add_dialogue("「Xenka 的預言寫道：英雄必須帶著三位最信任的老朋友才能成功！你被傳送風暴拆散的夥伴 Iolo、Shamino 與 Dupre 各自落在了蒙利多城與荒野附近，快沿著海岸找回他們。」")
            remove_answer("尋找同伴")
        elseif answer == "蒙利多城" then
            add_dialogue("「蒙利多城是高牆林立的戰士堡壘。另外，再往南邊走的大紅灌木叢旁藏有一處隱形入口的山洞，或許也留有更多線索。」")
            remove_answer("蒙利多城")
        else
            break
        end
    end
    add_dialogue("「去吧，應許的英雄！找回你的夥伴，將平衡帶回巨蛇之島。」")
    end_conversation()

    -- 標記原版 SI 傳送風暴完成旗標 (gflags[0x0006])
    set_flag(6, true)

    -- 恢復三位夥伴排程與玩家正常控制
    start_npc_schedule(1)
    start_npc_schedule(2)
    start_npc_schedule(3)
    set_camera_destination_angle(0)
    show_ui_elements()
    resume_input()
end
"""
    (SI_SCRIPTS_DIR / "si_intro_script.lua").write_text(si_intro_lua, encoding="utf-8")

    npc_lua_count = write_si_npc_scripts(npcs)
    print(f"[Scripts_SI] 已產出 {act_count} 支活動腳本、si_door.lua / si_key.lua 與 {npc_lua_count} 支繁體中文 NPC 腳本")


def write_si_engine_cfg() -> None:
    """步驟 5：產生獨立引擎設定檔 Data/si_engine.cfg"""
    cfg = """# 創世紀 7：巨蛇之島 重製版獨立設定檔
name = Ultima VII Part Two: Serpent Isle Revisited
game_mode = serpent_isle

# 本地化與中文字型設定
language = zh-TW
cjk_font = Data/Fonts/NotoSansTC-SemiBold.ttf
localization_path = Data/Localization_SI

# 巨蛇之島獨立資料、形狀表、腳本、世界表、角色對照表與存檔路徑（與黑月之門完全隔離）
data_path = Data/SI
scripts_path = Data/Scripts_SI
shape_table_path = Data/SI/shapetable_si.dat
roof_images_path = Data/SI/roofimages_si.csv
object_walkability_path = Data/SI/object_walkability_si.csv
terrain_walkable_path = Data/SI/terrain_walkable_si.csv
character_types_path = Data/SI/types_si.txt
realistic_characters_path = Data/RealisticCharacters_SI
realistic_portraits_path = Data/Portraits_SI
saves_path = Saves_SI

# 系統路徑
FontPath = Data/Fonts/
SpritePath = Images/
AudioPath = Audio/
sfx_bank = mt32

# 畫面與 3D 寫實視覺設定
h_res = 1920
v_res = 1080
h_renderres = 640
v_renderres = 360
bpp = 32
full_screen = 0
field_of_view = 10
fast_terrain = 0

object_upscale = 4
dialogue_bg_alpha = 0
realistic_portraits = 1
realistic_3d_materials = 1
realistic_3d_characters = 1

camera_zoom_speed = .2
camera_rotate_accelerate = 10
camera_rotate_topspeed = 4
camera_pan_accelerate = 10
camera_pan_topspeed = 15
camera_close_limit = 18
camera_far_limit = 64
ortho_zoom = .15

sound_volume = 100
music_volume = 100
weather_effects = 1
roof_meshes = 1
combat_style = 2
combat_auto_start_on_aggro = 1
spatial_sound_default_range = 32
spatial_sound_smooth_speed = 8
milliseconds_between_updates = 16.6666
port = 43000
turn_length = 3
"""
    (DATA_DIR / "si_engine.cfg").write_text(cfg, encoding="utf-8")
    print(f"[Config] 已寫入 {DATA_DIR / 'si_engine.cfg'}")


def main() -> None:
    parser = argparse.ArgumentParser(description="建置或局部刷新 Serpent Isle 專屬資產與腳本")
    parser.add_argument(
        "--refresh-shapetable-scripts",
        action="store_true",
        help="僅重建 shapetable_si.dat 並更新 si_door.lua / si_key.lua，保留既有 STATIC 與 NPC 腳本",
    )
    parser.add_argument(
        "--refresh-npc-scripts",
        action="store_true",
        help="僅更新 Scripts_SI/npc_*.lua 繁中對話腳本，保留既有 STATIC、shapetable 與系統腳本",
    )
    args = parser.parse_args()

    if args.refresh_shapetable_scripts:
        build_si_shapetable()
        write_si_utility_scripts()
        print("已完成 shapetable_si.dat 與 si_door.lua / si_key.lua 局部刷新！")
        return

    if args.refresh_npc_scripts:
        npcs = parse_si_npcs()
        cnt = write_si_npc_scripts(npcs)
        print(f"已完成 {cnt} 支 SI NPC 繁體中文對話腳本刷新！")
        return

    copy_si_static()
    build_si_shapetable()
    build_si_world_tables()
    build_si_title_image()
    build_si_localization()
    npcs = parse_si_npcs()
    build_si_scripts(npcs)
    write_si_engine_cfg()
    print("巨蛇之島獨立資產建置完成！")


if __name__ == "__main__":
    main()
