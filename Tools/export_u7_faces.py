# -*- coding: utf-8 -*-
"""
從 Ultima VII 原版 PALETTES.FLX 與 FACES.VGA 匯出全部 296 張像素頭像，
並結合 Lua NPC 腳本名稱建立 manifest.json 供批次真人頭像生成使用。
"""

import glob
import json
import os
import re
import struct
from PIL import Image

REPO_ROOT = r"D:\github_games\U7Revisited"
PALETTES_PATH = os.path.join(REPO_ROOT, "Redist", "Data", "U7", "STATIC", "PALETTES.FLX")
FACES_PATH = os.path.join(REPO_ROOT, "Redist", "Data", "U7", "STATIC", "FACES.VGA")
SCRIPTS_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "Scripts")
WORK_DIR = os.path.join(REPO_ROOT, "Tools", "portraits_work")
ORIG_DIR = os.path.join(WORK_DIR, "orig")
MANIFEST_PATH = os.path.join(WORK_DIR, "manifest.json")

# 核心劇情與特殊角色名稱對照表（補足無獨立 npc_*.lua 檔名的角色或明確幀差異）
KNOWN_NAMES = {
    (0, 0): "Avatar (Male Hero, blond hair, brown leather tunic)",
    (0, 1): "Avatar (Female Heroine, reddish-brown hair, brown leather tunic)",
    (1, 0): "Iolo (elderly bearded bard, white beard and hair, blue tunic)",
    (2, 0): "Spark (young boy companion, messy hair)",
    (2, 1): "Spark (alternate expression)",
    (3, 0): "Shamino (noble ranger, brown hair and beard, red/green tunic)",
    (4, 0): "Dupre (paladin knight, dark beard, armor/red cape)",
    (124, 0): "Jaana (female druid healer)",
    (141, 0): "Gargoyle NPC (horned red-skinned winged gargoyle)",
    (141, 1): "Gargoyle NPC (expression 2)",
    (142, 0): "Gargoyle NPC 2 (horned fantasy gargoyle)",
    (142, 1): "Gargoyle NPC 2 (expression 2)",
    (144, 0): "Wislem / Winged Gargoyle elder",
    (144, 1): "Wislem / Winged Gargoyle elder (expression 2)",
    (286, 0): "The Guardian (menacing crimson-skinned horned demon/giant overlord)",
    (286, 1): "The Guardian (snarling expression)",
    (286, 2): "The Guardian (angry expression)",
    (286, 3): "The Guardian (shouting expression)",
}


def parse_flx(data: bytes):
    magic1, count, magic2 = struct.unpack_from("<III", data, 0x50)
    entries = []
    for i in range(count):
        off, length = struct.unpack_from("<II", data, 0x80 + i * 8)
        entries.append((off, length))
    return entries


def load_base_palette(pal_path: str):
    with open(pal_path, "rb") as f:
        data = f.read()
    entries = parse_flx(data)
    off, length = entries[0]
    raw = data[off : off + length]
    palette = []
    for j in range(256):
        r = min(255, raw[j * 3] * 4)
        g = min(255, raw[j * 3 + 1] * 4)
        b = min(255, raw[j * 3 + 2] * 4)
        a = 0 if j == 255 else 255
        palette.append((r, g, b, a))
    return palette


def build_npc_name_map():
    """從 Redist/Data/Scripts/npc_*.lua 檔名解析 NPC ID 與英文角色名"""
    npc_names = {}
    for path in sorted(glob.glob(os.path.join(SCRIPTS_DIR, "npc_*.lua"))):
        base = os.path.basename(path)
        m = re.match(r"^npc_(.+?)_(\d{4})\.lua$", base)
        if not m:
            continue
        raw_name, id_str = m.group(1), int(m.group(2))
        clean_name = raw_name.replace("_", " ").title()
        # 若有多個檔案對應同一個 ID，保留較簡短主要名稱
        if id_str not in npc_names or len(clean_name) < len(npc_names[id_str]):
            npc_names[id_str] = clean_name
    return npc_names


def decode_faces():
    os.makedirs(ORIG_DIR, exist_ok=True)
    palette = load_base_palette(PALETTES_PATH)
    npc_names = build_npc_name_map()

    with open(FACES_PATH, "rb") as f:
        data = f.read()

    entries = parse_flx(data)
    manifest = []

    for shape_id, (this_offset, this_length) in enumerate(entries):
        if this_offset == 0 or this_length == 0:
            continue

        first_data = struct.unpack_from("<I", data, this_offset)[0]
        if first_data != this_length:
            # 與 LoadingState.cpp 相同，僅處理 RLE shape
            continue

        header_len = struct.unpack_from("<I", data, this_offset + 4)[0]
        frame_count = (header_len - 4) // 4
        frame_offsets = [0]
        for i in range(1, frame_count):
            frame_offsets.append(struct.unpack_from("<I", data, this_offset + 4 + i * 4)[0])

        for frame_id in range(frame_count):
            pos = this_offset + (header_len if frame_id == 0 else frame_offsets[frame_id])
            w2, w1, h1, h2 = struct.unpack_from("<hhhh", data, pos)
            pos += 8

            width = w2 + w1 + 1
            height = h1 + h2 + 1
            x_draw_off = w2
            y_draw_off = h2

            img = Image.new("RGBA", (width, height), (0, 0, 0, 0))
            px = img.load()

            while True:
                block_data = struct.unpack_from("<H", data, pos)[0]
                pos += 2
                if block_data == 0:
                    break

                span_length = block_data >> 1
                span_type = block_data & 1
                x_start = struct.unpack_from("<h", data, pos)[0]
                y_start = struct.unpack_from("<h", data, pos + 2)[0]
                pos += 4

                x_start += width - x_draw_off - 1
                y_start += height - y_draw_off - 1

                if span_type == 0:
                    for i in range(span_length):
                        val = data[pos]
                        pos += 1
                        if 0 <= x_start + i < width and 0 <= y_start < height:
                            px[x_start + i, y_start] = palette[val]
                else:
                    end_x = x_start + span_length
                    while x_start < end_x:
                        run_data = data[pos]
                        pos += 1
                        run_length = run_data >> 1
                        run_type = run_data & 1
                        if run_type == 0:
                            for i in range(run_length):
                                val = data[pos]
                                pos += 1
                                if 0 <= x_start + i < width and 0 <= y_start < height:
                                    px[x_start + i, y_start] = palette[val]
                        else:
                            val = data[pos]
                            pos += 1
                            col = palette[val]
                            for i in range(run_length):
                                if 0 <= x_start + i < width and 0 <= y_start < height:
                                    px[x_start + i, y_start] = col
                        x_start += run_length

            out_name = f"face_{shape_id}_{frame_id}.png"
            out_path = os.path.join(ORIG_DIR, out_name)
            img.save(out_path)

            role_desc = KNOWN_NAMES.get((shape_id, frame_id))
            if not role_desc:
                base_npc = npc_names.get(shape_id, f"NPC #{shape_id}")
                role_desc = base_npc if frame_id == 0 else f"{base_npc} (variant frame {frame_id})"

            manifest.append(
                {
                    "shape": shape_id,
                    "frame": frame_id,
                    "filename": out_name,
                    "width": width,
                    "height": height,
                    "role": role_desc,
                }
            )

    with open(MANIFEST_PATH, "w", encoding="utf-8") as f:
        json.dump(manifest, f, ensure_ascii=False, indent=2)

    print(f"Exported {len(manifest)} original portraits to {ORIG_DIR}")
    print(f"Manifest saved to {MANIFEST_PATH}")


if __name__ == "__main__":
    decode_faces()
