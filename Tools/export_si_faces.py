# -*- coding: utf-8 -*-
"""
從《創世紀 7：巨蛇之島》原版 Data/SI/STATIC/palettes.flx 與 faces.vga 匯出全部 184 張像素頭像，
結合 initgame.dat 的 NPC 名單建立 manifest_si_portraits.json 供批次真人頭像生成使用，
並先將 6 張跨代核心老面孔（男/女聖者、Dupre、Shamino、Iolo、Lord British）過渡同步至 Data/Portraits_SI/。
"""

import json
import os
import pathlib
import shutil
import struct
from PIL import Image

REPO_ROOT = pathlib.Path(r"D:\github_games\U7Revisited")
SI_STATIC_DIR = REPO_ROOT / "Redist" / "Data" / "SI" / "STATIC"
PALETTES_PATH = SI_STATIC_DIR / "palettes.flx"
FACES_PATH = SI_STATIC_DIR / "faces.vga"
INITGAME_PATH = SI_STATIC_DIR / "initgame.dat"

BG_PORTRAITS_DIR = REPO_ROOT / "Redist" / "Data" / "Portraits"
SI_PORTRAITS_DIR = REPO_ROOT / "Redist" / "Data" / "Portraits_SI"

WORK_DIR = REPO_ROOT / "Tools" / "si_portraits_work"
ORIG_DIR = WORK_DIR / "orig"
MANIFEST_PATH = WORK_DIR / "manifest_si_portraits.json"

KNOWN_SI_ROLES = {
    (0, 0): "Avatar Female Heroine (blonde medieval adventurer woman, leather tunic & red cloak)",
    (0, 1): "Avatar Male Hero (blond bearded medieval adventurer man, leather armor & red cloak)",
    (0, 2): "Avatar Female Alternate Portrait (warm-tan wavy brown-haired woman, red cloak)",
    (0, 3): "Avatar Male Alternate Portrait (bronze-skinned man with flowing brown hair, red cloak)",
    (0, 4): "Avatar Female Dark-skinned Portrait (dark-skinned brunette heroine, green eyes, red cloak)",
    (0, 5): "Avatar Male Dark-skinned Portrait (dark-skinned bearded man, red cloak)",
    (1, 0): "Dupre (noble paladin knight, brown hair, beard, gleaming plate armor & red cloak)",
    (2, 0): "Shamino (medieval ranger, brown hair, mustache, brown coif hood)",
    (3, 0): "Iolo (elderly bearded medieval bard, white hair and full white beard, brown tunic)",
    (64, 0): "Cantra (young red-haired Monitor warrior maiden wearing silver circlet)",
    (69, 0): "Marsten (stern bearded Monitor commander in royal blue/purple tunic)",
    (74, 0): "Shazzana (one-eyed fierce red-haired female Monitor warrior with eyepatch & chainmail)",
    (149, 0): "Gwenno (pale blue-eyed woman with dark hood, red lips, sorrowful/frozen expression)",
    (211, 0): "Thoxa (calm Xenka monk wearing brown/white fur-trimmed winter hooded parka)",
    (280, 0): "Lord British (regal bearded man with brown hair and silver headband/crown)",
    (286, 0): "Xenka Monk (hooded prophetic monk of Xenka)",
    (301, 0): "Batlin (shocked/horrified bearded red/orange-haired Fellowship leader)",
}


def parse_flx(data: bytes):
    count = struct.unpack_from("<I", data, 0x54)[0]
    entries = []
    for i in range(count):
        off, length = struct.unpack_from("<II", data, 0x80 + i * 8)
        entries.append((off, length))
    return entries


def load_base_palette(pal_path: pathlib.Path):
    data = pal_path.read_bytes()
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


def build_si_npc_name_map() -> dict[int, str]:
    """從 initgame.dat 內的 npc.dat 解析全 356 位 SI NPC 名稱"""
    data = INITGAME_PATH.read_bytes()
    cnt = struct.unpack_from("<I", data, 0x54)[0]
    npc_b = b""
    for i in range(cnt):
        off, sz = struct.unpack_from("<II", data, 0x80 + i * 8)
        if off > 0 and sz > 13:
            nm = data[off : off + 13].split(b"\x00")[0].decode("ascii", errors="ignore").lower()
            if nm == "npc.dat":
                npc_b = data[off + 13 : off + sz]
                break
    npc_names: dict[int, str] = {}
    if not npc_b:
        return npc_names

    n1, n2 = struct.unpack_from("<HH", npc_b, 0)
    pos = 4
    for i in range(n1 + n2):
        rec = npc_b[pos : pos + 117]
        typ = struct.unpack_from("<H", rec, 4)[0]
        ref = struct.unpack_from("<H", rec, 14)[0]
        raw_name = rec[101:117].split(b"\x00")[0].decode("latin1", errors="ignore").strip()
        if raw_name:
            npc_names[i] = raw_name
        pos += 117
        if typ != 0 and (ref != 0 or i == 0):
            while pos < len(npc_b):
                l = npc_b[pos]
                pos += 1
                if l == 0:
                    break
                if l == 1:
                    continue
                pos += l
    return npc_names


def decode_si_faces():
    ORIG_DIR.mkdir(parents=True, exist_ok=True)
    SI_PORTRAITS_DIR.mkdir(parents=True, exist_ok=True)

    palette = load_base_palette(PALETTES_PATH)
    npc_names = build_si_npc_name_map()

    data = FACES_PATH.read_bytes()
    entries = parse_flx(data)
    manifest = []

    for shape_id, (this_offset, this_length) in enumerate(entries):
        if this_offset == 0 or this_length == 0:
            continue

        first_data = struct.unpack_from("<I", data, this_offset)[0]
        if first_data != this_length:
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
            if width <= 0 or height <= 0 or width > 256 or height > 256:
                continue

            img = Image.new("RGBA", (width, height), (0, 0, 0, 0))
            px = img.load()

            while pos + 2 <= this_offset + this_length:
                block_data = struct.unpack_from("<H", data, pos)[0]
                pos += 2
                if block_data == 0 or pos + 4 > this_offset + this_length:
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
                            for i in range(run_length):
                                if 0 <= x_start + i < width and 0 <= y_start < height:
                                    px[x_start + i, y_start] = palette[val]
                        x_start += run_length

            filename = f"face_{shape_id}_{frame_id}.png"
            img.save(ORIG_DIR / filename)

            role = KNOWN_SI_ROLES.get((shape_id, frame_id))
            if not role:
                base_name = npc_names.get(shape_id, f"SI Face {shape_id}")
                role = base_name if frame_id == 0 else f"{base_name} (frame {frame_id})"

            manifest.append({
                "shape": shape_id,
                "frame": frame_id,
                "filename": filename,
                "role": role,
                "width": width,
                "height": height,
            })

    MANIFEST_PATH.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")

    # 過渡同步 6 位跨代熟面孔（注意：SI 的 face_0_0 為女性聖者、face_0_1 為男性聖者，與 BG 的 0/1 剛好對調！
    # 待 17:56 生成 SI 原版 sheet_01 後將覆蓋成 100% 依 SI 原版臉譜繪製版本）
    interim_map = [
        ("face_0_0.png", "face_0_1.png"),     # SI 0_0 = 女聖者 <- BG 0_1
        ("face_0_1.png", "face_0_0.png"),     # SI 0_1 = 男聖者 <- BG 0_0
        ("face_1_0.png", "face_4_0.png"),     # Dupre
        ("face_2_0.png", "face_3_0.png"),     # Shamino
        ("face_3_0.png", "face_1_0.png"),     # Iolo
        ("face_280_0.png", "face_23_0.png"),  # Lord British
    ]
    synced = 0
    for dst_name, src_name in interim_map:
        src = BG_PORTRAITS_DIR / src_name
        dst = SI_PORTRAITS_DIR / dst_name
        if src.exists():
            shutil.copy2(src, dst)
            synced += 1

    print(
        f"[SI Faces] 已匯出 {len(manifest)} 張原版 SI 頭像至 {ORIG_DIR}\n"
        f"[SI Faces] 清冊寫入 {MANIFEST_PATH}\n"
        f"[SI Faces] 過渡預載 {synced} 張跨代熟面孔真人頭像至 {SI_PORTRAITS_DIR}"
    )


if __name__ == "__main__":
    decode_si_faces()
