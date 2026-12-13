# -*- coding: utf-8 -*-
"""
建置《創世紀 7：巨蛇之島》 (Serpent Isle) 專屬 3D 角色與高清真人圖集管線：
1. 比對 BG 與 SI 原版 SHAPES.VGA 像素：對 100% 像素一致且已完成的 BG 高清真人／寫實生物直接安全轉用；
2. 對全部 SI 獨有像素角色與生物（含 Monk/Thoxa, Pikeman, Gwenno, Goblin, Automaton, Gwani, Leopard, Ice Dragon 等），
   直接從 SI 原版 shapes.vga + palettes.flx 解碼 8 方向行走幀並放大對齊成標準 1024x2048 3D WalkSheet (.png + .txt)；
3. 產出與 BG 完全隔離的 Redist/Data/SI/types_si.txt 與 Redist/Data/RealisticCharacters_SI/；
4. 同步匯出 4x4 姿勢參考圖 Tools/si_characters_work/refs/*.png 與 manifest_si.json 供後續攝影級真人升級使用。
"""

import hashlib
import json
import os
import pathlib
import re
import shutil
import struct
import sys

import numpy as np
from PIL import Image, ImageDraw

REPO_ROOT = pathlib.Path(r"D:\github_games\U7Revisited")
REDIST_DIR = REPO_ROOT / "Redist"
DATA_DIR = REDIST_DIR / "Data"

SI_STATIC_DIR = DATA_DIR / "SI" / "STATIC"
BG_STATIC_DIR = DATA_DIR / "U7" / "STATIC"
BG_TYPES_TXT = REDIST_DIR / "Images" / "WalkSheets" / "Types" / "types.txt"
BG_REALISTIC_DIR = DATA_DIR / "RealisticCharacters"

SI_TYPES_TXT = DATA_DIR / "SI" / "types_si.txt"
SI_REALISTIC_DIR = DATA_DIR / "RealisticCharacters_SI"
SI_REALISTIC_TYPES_DIR = SI_REALISTIC_DIR / "Types"

SI_WORK_DIR = REPO_ROOT / "Tools" / "si_characters_work"
SI_REFS_DIR = SI_WORK_DIR / "refs"
SI_GEN_DIR = SI_WORK_DIR / "gen"
SI_MANIFEST_PATH = SI_WORK_DIR / "manifest_si.json"

CELL_OUT = 256
TARGET_FILL_H = 0.88
FOOT_TARGET_Y = CELL_OUT - 1
REF_BG = (232, 236, 240, 255)
DIV_COLOR = (196, 202, 210, 255)

# 從 process_realistic_characters.py 匯入標準品質稽核與 8x4 組裝邏輯，確保 100% 相容 C++ LoadCharacterSheet
sys.path.insert(0, str(REPO_ROOT / "Tools"))
from process_realistic_characters import assemble_8x4_sheet, audit_sheet_file  # noqa: E402


def read_flx_strings(flx_path: pathlib.Path) -> list[str]:
    data = flx_path.read_bytes()
    cnt = struct.unpack_from("<I", data, 0x54)[0]
    out: list[str] = []
    for i in range(cnt):
        off, sz = struct.unpack_from("<II", data, 0x80 + i * 8)
        if off > 0 and sz > 0:
            out.append(data[off : off + sz].split(b"\x00")[0].decode("latin1", errors="ignore"))
        else:
            out.append("")
    return out


def read_si_palette0(pal_flx_path: pathlib.Path) -> list[tuple[int, int, int, int]]:
    data = pal_flx_path.read_bytes()
    off, sz = struct.unpack_from("<II", data, 0x80)
    raw = data[off : off + sz]
    pal = [(raw[i * 3] * 4, raw[i * 3 + 1] * 4, raw[i * 3 + 2] * 4, 255) for i in range(256)]
    pal[255] = (0, 0, 0, 0)
    return pal


def load_vga_chunks(vga_path: pathlib.Path) -> dict[int, tuple[bytes, list[int]]]:
    """讀取 SHAPES.VGA（150..1023）各形狀原始資料塊與每幀偏移表"""
    data = vga_path.read_bytes()
    cnt = struct.unpack_from("<I", data, 0x54)[0]
    shapes: dict[int, tuple[bytes, list[int]]] = {}
    for s in range(150, min(cnt, 1024)):
        off, sz = struct.unpack_from("<II", data, 0x80 + s * 8)
        if off == 0 or sz < 8:
            continue
        chunk = data[off : off + sz]
        if struct.unpack_from("<I", chunk, 0)[0] != sz:
            continue
        f0 = struct.unpack_from("<I", chunk, 4)[0]
        if f0 < 8 or f0 > sz:
            continue
        nf = (f0 - 4) // 4
        offsets = [struct.unpack_from("<I", chunk, 4 + i * 4)[0] for i in range(nf)]
        shapes[s] = (chunk, offsets)
    return shapes


def get_frame_bytes(chunk: bytes, offsets: list[int], frame_idx: int) -> bytes | None:
    if frame_idx < 0 or frame_idx >= len(offsets):
        return None
    start = offsets[frame_idx]
    end = offsets[frame_idx + 1] if (frame_idx + 1 < len(offsets) and offsets[frame_idx + 1] > start) else len(chunk)
    if start >= len(chunk) or end <= start or end > len(chunk):
        return None
    return chunk[start:end]


def decode_rle_to_rgba(frame_bytes: bytes, pal: list[tuple[int, int, int, int]]) -> Image.Image | None:
    """解碼單幀 RLE 形狀為透明背景 RGBA Image"""
    if len(frame_bytes) < 8:
        return None
    xr, xl, ya, yb = struct.unpack_from("<hhhh", frame_bytes, 0)
    w = xr + xl + 1
    h = ya + yb + 1
    if w <= 0 or h <= 0 or w > 256 or h > 256:
        return None

    img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    px = img.load()
    sz = len(frame_bytes)
    pos = 8
    opaque = 0

    while pos + 2 <= sz:
        slen = struct.unpack_from("<H", frame_bytes, pos)[0]
        pos += 2
        if slen == 0 or pos + 4 > sz:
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
                    rgba = pal[col]
                    for _ in range(rc):
                        if 0 <= cx < w and 0 <= sy < h:
                            px[cx, sy] = rgba
                            if rgba[3] > 0:
                                opaque += 1
                        cx += 1
                else:
                    for _ in range(rc):
                        if pos >= sz:
                            break
                        col = frame_bytes[pos]
                        pos += 1
                        rgba = pal[col]
                        if 0 <= cx < w and 0 <= sy < h:
                            px[cx, sy] = rgba
                            if rgba[3] > 0:
                                opaque += 1
                        cx += 1
                rem -= rc
        else:
            for k in range(cnt_px):
                if pos >= sz:
                    break
                col = frame_bytes[pos]
                pos += 1
                rgba = pal[col]
                if 0 <= sx + k < w and 0 <= sy < h:
                    px[sx + k, sy] = rgba
                    if rgba[3] > 0:
                        opaque += 1

    if opaque == 0:
        return None
    return img


def collect_si_actors() -> tuple[dict[int, list[tuple[int, str]]], set[int]]:
    """收集 SI initgame.dat 所有 NPC 與 monsters.dat 怪物形狀"""
    init_data = (SI_STATIC_DIR / "initgame.dat").read_bytes()
    icnt = struct.unpack_from("<I", init_data, 0x54)[0]
    npc_b = b""
    for i in range(icnt):
        off, sz = struct.unpack_from("<II", init_data, 0x80 + i * 8)
        if off > 0 and sz > 13 and init_data[off : off + 13].split(b"\x00")[0].decode("ascii", errors="ignore").lower() == "npc.dat":
            npc_b = init_data[off + 13 : off + sz]
            break

    npc_by_shape: dict[int, list[tuple[int, str]]] = {}
    if npc_b:
        n1, n2 = struct.unpack_from("<HH", npc_b, 0)
        pos = 4
        for i in range(n1 + n2):
            rec = npc_b[pos : pos + 117]
            sh = struct.unpack_from("<H", rec, 2)[0] & 0x3FF
            typ = struct.unpack_from("<H", rec, 4)[0]
            ref = struct.unpack_from("<H", rec, 14)[0]
            name = rec[101:117].split(b"\x00")[0].decode("latin1", errors="ignore").strip()
            npc_by_shape.setdefault(sh, []).append((i, name))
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

    mon_b = (SI_STATIC_DIR / "monsters.dat").read_bytes()
    mcnt = mon_b[0]
    rec_len = (len(mon_b) - 1) // mcnt if mcnt else 25
    mon_shapes: set[int] = set()
    for k in range(mcnt):
        rec = mon_b[1 + k * rec_len : 1 + (k + 1) * rec_len]
        if len(rec) >= 2:
            sh = struct.unpack_from("<H", rec, 0)[0] & 0x3FF
            mon_shapes.add(sh)

    return npc_by_shape, mon_shapes


def load_bg_pixel_stem_map(bg_vga: dict[int, tuple[bytes, list[int]]]) -> dict[str, list[tuple[int, str]]]:
    """讀取 BG types.txt 並建立 frame 0 MD5 -> [(bg_shape, bg_stem), ...]"""
    bg_types: dict[int, str] = {}
    for line in BG_TYPES_TXT.read_text(encoding="utf-8", errors="ignore").splitlines():
        s = line.split("#", 1)[0].strip()
        if not s:
            continue
        parts = s.split()
        if len(parts) >= 2 and parts[0].isdigit():
            bg_types[int(parts[0])] = parts[1]

    md5_map: dict[str, list[tuple[int, str]]] = {}
    for bs, stem in bg_types.items():
        if bs in bg_vga:
            chunk, offs = bg_vga[bs]
            fb = get_frame_bytes(chunk, offs, 0)
            if fb:
                md5 = hashlib.md5(fb).hexdigest()
                md5_map.setdefault(md5, []).append((bs, stem))
    return md5_map


def resolve_si_frame_img(chunk: bytes, offs: list[int], idx: int, pal: list[tuple[int, int, int, int]], fallback_idx: int) -> Image.Image | None:
    fb = get_frame_bytes(chunk, offs, idx)
    if fb:
        im = decode_rle_to_rgba(fb, pal)
        if im is not None:
            return im
    fb2 = get_frame_bytes(chunk, offs, fallback_idx)
    if fb2:
        im2 = decode_rle_to_rgba(fb2, pal)
        if im2 is not None:
            return im2
    fb0 = get_frame_bytes(chunk, offs, 0)
    if fb0:
        return decode_rle_to_rgba(fb0, pal)
    return None


def upright_transform(cell_img: Image.Image) -> Image.Image:
    """
    原版 Ultima 7 役者圖為 45° 斜角側俯視（頭在右上／左上，腳在對角），
    旋轉為直立雙腳踩地構圖，確保在 RealisticCharacters 3D 浮雕渲染中站姿筆直不傾斜。
    依左下與右下像素重心判別原本朝左(-45°)或朝右(+45°)傾斜，做對應角度扶正。
    """
    bbox = cell_img.getbbox()
    if bbox is None:
        return cell_img
    crop = cell_img.crop(bbox)
    arr = np.array(crop, dtype=np.uint8)
    h, w, _ = arr.shape
    mask = arr[:, :, 3] > 24
    # 若原圖本身偏扁平寬廣（如蛇、史萊姆、動物），不做大幅旋轉
    if w >= h * 1.45 or h < 12:
        return cell_img

    ys, xs = np.where(mask)
    if xs.size < 16:
        return cell_img
    top_x = float(xs[ys < h * 0.35].mean()) if np.any(ys < h * 0.35) else w * 0.5
    bot_x = float(xs[ys > h * 0.65].mean()) if np.any(ys > h * 0.65) else w * 0.5
    dx = top_x - bot_x
    # 上半部明顯偏右 => 逆時針轉 +38° 扶正；上半部明顯偏左 => 順時針轉 -38° 扶正
    if abs(dx) < max(2.0, w * 0.10):
        return cell_img
    angle = 38.0 if dx > 0 else -38.0
    pad = max(w, h)
    canvas = Image.new("RGBA", (w + pad * 2, h + pad * 2), (0, 0, 0, 0))
    canvas.paste(crop, (pad, pad), crop)
    rot = canvas.rotate(angle, resample=Image.Resampling.BICUBIC, expand=True)
    return rot


def upscale_and_place_cell(cell_img: Image.Image, scale_h: float, common_w_scale: float | None = None) -> Image.Image:
    """將原版低解析透明像素幀扶正並高清化，並依統一倍率與腳底基線對齊置入 256x256 透明格"""
    upright = upright_transform(cell_img)
    bbox = upright.getbbox()
    if bbox is None:
        return Image.new("RGBA", (CELL_OUT, CELL_OUT), (0, 0, 0, 0))
    crop = upright.crop(bbox)
    cw, ch = crop.size
    # 先執行 2x 最近鄰預放大保持銳利結構，再 Lanczos 平滑放大至目標比例
    pre = crop.resize((cw * 2, ch * 2), Image.Resampling.NEAREST)
    tw = max(1, min(CELL_OUT - 4, int(round(cw * scale_h))))
    th = max(1, min(CELL_OUT - 4, int(round(ch * scale_h))))
    if max(tw, th) > CELL_OUT - 4:
        fit = (CELL_OUT - 4) / float(max(tw, th))
        tw = max(1, int(round(tw * fit)))
        th = max(1, int(round(th * fit)))
    resized = pre.resize((tw, th), Image.Resampling.LANCZOS)

    # 對輕微細碎半透明邊緣微幅修整，保持 3D 浮雕輪廓清晰
    arr = np.array(resized, dtype=np.uint8)
    arr[arr[:, :, 3] < 28, 3] = 0
    clean = Image.fromarray(arr, mode="RGBA")

    canvas = Image.new("RGBA", (CELL_OUT, CELL_OUT), (0, 0, 0, 0))
    alpha_mask = arr[:, :, 3] >= 28
    xs = np.where(alpha_mask)[1]
    com_x = float(xs.mean()) if xs.size > 0 else tw * 0.5
    paste_x = int(round(CELL_OUT * 0.5 - com_x))
    paste_x = max(0, min(CELL_OUT - tw, paste_x))
    paste_y = max(0, FOOT_TARGET_Y + 1 - th)
    canvas.paste(clean, (paste_x, paste_y), clean)
    return canvas


def save_ref_4x4(grid_4x4: list[list[Image.Image]], out_path: pathlib.Path) -> None:
    """將對齊後的 4x4 動作表貼在 #E8ECF0 參考底色上，供之後 image-generator 真人升級使用"""
    sheet = Image.new("RGBA", (CELL_OUT * 4, CELL_OUT * 4), REF_BG)
    for r in range(4):
        for c in range(4):
            sheet.paste(grid_4x4[r][c], (c * CELL_OUT, r * CELL_OUT), grid_4x4[r][c])
    draw = ImageDraw.Draw(sheet)
    for k in range(1, 4):
        draw.line([(k * CELL_OUT, 0), (k * CELL_OUT, CELL_OUT * 4 - 1)], fill=DIV_COLOR, width=1)
        draw.line([(0, k * CELL_OUT), (CELL_OUT * 4 - 1, k * CELL_OUT)], fill=DIV_COLOR, width=1)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    sheet.save(out_path, format="PNG")


def sanitize_stem(raw: str, shape_id: int) -> str:
    s = re.sub(r"[^a-z0-9]+", "_", (raw or "").strip().lower()).strip("_")
    if not s:
        s = "creature"
    return f"si_{s}_{shape_id}"


def build_si_characters() -> None:
    SI_REALISTIC_TYPES_DIR.mkdir(parents=True, exist_ok=True)
    SI_REFS_DIR.mkdir(parents=True, exist_ok=True)
    SI_GEN_DIR.mkdir(parents=True, exist_ok=True)

    pal = read_si_palette0(SI_STATIC_DIR / "palettes.flx")
    si_names = read_flx_strings(SI_STATIC_DIR / "text.flx")
    si_vga = load_vga_chunks(SI_STATIC_DIR / "shapes.vga")
    bg_vga = load_vga_chunks(BG_STATIC_DIR / "SHAPES.VGA")
    bg_md5_map = load_bg_pixel_stem_map(bg_vga)
    npc_by_shape, mon_shapes = collect_si_actors()

    # 1. 同步男女主角真人立體 WalkSheets 至 Data/RealisticCharacters_SI/
    for avatar_stem in ("avatar_male", "avatar_female"):
        for ext in (".png", ".txt"):
            src = BG_REALISTIC_DIR / f"{avatar_stem}{ext}"
            if src.exists():
                shutil.copy2(src, SI_REALISTIC_DIR / f"{avatar_stem}{ext}")

    all_actor_shapes = sorted(set(npc_by_shape.keys()) | mon_shapes | {721, 989})

    types_lines = [
        "# Serpent Isle NPC & monster shape -> character sheet Types/<stem>.png",
        "# Generated from Data/SI/STATIC/shapes.vga by Tools/build_si_characters.py",
        "# Pixel-exact shapes reuse completed RealisticCharacters/Types sheets;",
        "# SI-unique shapes use HD 8x4 WalkSheets converted from SI native VGA art (upgradable via --si).",
        "",
    ]

    manifest_entries: list[dict] = []
    copied_realistic = 0
    built_si_hd = 0
    skipped_invalid = 0

    for sh in all_actor_shapes:
        if sh not in si_vga:
            skipped_invalid += 1
            continue
        chunk, offs = si_vga[sh]
        # 驗證至少具備有效 standing frame 0 與 16（與 C++ FillNpcActionTextures 門檻一致）
        im0 = resolve_si_frame_img(chunk, offs, 0, pal, 0)
        im16 = resolve_si_frame_img(chunk, offs, 16, pal, 0)
        if im0 is None or im16 is None:
            skipped_invalid += 1
            continue

        # 主角 721 / 989 由 C++ ApplyAvatarWalkTextures 獨立處理，但同時也產出 SI 備用紀錄
        fb0 = get_frame_bytes(chunk, offs, 0)
        md5 = hashlib.md5(fb0).hexdigest() if fb0 else ""
        si_name = (si_names[sh] if sh < len(si_names) else "").strip()
        sample_npcs = [nm for _, nm in npc_by_shape.get(sh, []) if nm][:5]
        is_core_npc = sh in npc_by_shape

        # A. 檢查是否與 BG 某角色 100% 像素一致且已完成真人／寫實生物圖集
        bg_matches = bg_md5_map.get(md5, [])
        reused_bg_stem = None
        for _, cand_stem in bg_matches:
            src_png = BG_REALISTIC_DIR / "Types" / f"{cand_stem}.png"
            src_txt = BG_REALISTIC_DIR / "Types" / f"{cand_stem}.txt"
            if src_png.exists() and src_txt.exists():
                reused_bg_stem = cand_stem
                break

        if reused_bg_stem is not None:
            shutil.copy2(
                BG_REALISTIC_DIR / "Types" / f"{reused_bg_stem}.png",
                SI_REALISTIC_TYPES_DIR / f"{reused_bg_stem}.png",
            )
            shutil.copy2(
                BG_REALISTIC_DIR / "Types" / f"{reused_bg_stem}.txt",
                SI_REALISTIC_TYPES_DIR / f"{reused_bg_stem}.txt",
            )
            if sh not in (721, 989):
                types_lines.append(f"{sh} {reused_bg_stem} # SI:{si_name or 'actor'} (pixel-match BG realistic)")
            copied_realistic += 1
            manifest_entries.append({
                "shape_id": sh,
                "stem": reused_bg_stem,
                "rel": f"Types/{reused_bg_stem}.png",
                "si_name": si_name,
                "sample_npcs": sample_npcs,
                "source": "bg_pixel_match",
                "status": "realistic_ready",
                "priority": "P0_done",
            })
            continue

        # B. SI 獨有像素（或尚待 17:56 生成的 scorpion/sheep）-> 以 SI 原版 shapes.vga 轉為高清 3D 8x4 WalkSheet
        stem = sanitize_stem(si_name, sh)
        if sh in (721, 989):
            # 721/989 已使用 BG avatar_male/female，這裡僅作為類型對照補全不寫入 types_si.txt 覆蓋主角
            continue

        # 收集 8 幀：North (0,1,0,2) 與 South (16,17,16,18)
        n_frames = [resolve_si_frame_img(chunk, offs, fi, pal, 0) for fi in (0, 1, 0, 2)]
        s_frames = [resolve_si_frame_img(chunk, offs, fi, pal, 16) for fi in (16, 17, 16, 18)]

        # 原版 U7 役者圖為經典斜角躺姿（左上方視角），而 RealisticCharacters 使用「直立正面朝向」4x4 網格：
        # 先維持原版立體剪影（不硬旋轉破壞肢體，並保持 100% 腳底與中心對齊），讓 C++ 立體浮雕與投射陰影完美呈現！
        # Row 0 (S) & Row 1 (SE): South，Row 2 (E) & Row 3 (N): North
        raw_rows = [
            [im for im in s_frames],
            [im for im in s_frames],
            [im.transpose(Image.Transpose.FLIP_LEFT_RIGHT) for im in n_frames],
            [im for im in n_frames],
        ]

        heights = []
        for row in raw_rows:
            for im in row:
                u = upright_transform(im)
                bb = u.getbbox()
                if bb is not None:
                    heights.append(bb[3] - bb[1])
        median_orig_h = float(np.median(heights)) if heights else 24.0
        target_px_h = CELL_OUT * TARGET_FILL_H
        scale_h = target_px_h / max(1.0, median_orig_h)
        logical_cell = round(max(28.0, min(280.0, CELL_OUT / scale_h)), 2)

        grid_4x4 = [
            [upscale_and_place_cell(raw_rows[r][c], scale_h) for c in range(4)]
            for r in range(4)
        ]

        sheet_8x4 = assemble_8x4_sheet(grid_4x4)
        out_png = SI_REALISTIC_TYPES_DIR / f"{stem}.png"
        out_txt = SI_REALISTIC_TYPES_DIR / f"{stem}.txt"
        sheet_8x4.save(out_png, format="PNG")
        out_txt.write_text(f"walk 4\nlogical_cell {logical_cell}\n", encoding="utf-8")

        ok, issues = audit_sheet_file(str(out_png))
        if not ok:
            print(f"  WARN [{stem}] audit: {issues}")

        # 同步匯出 4x4 姿勢參考卡供後續攝影級真人 AI 升級
        save_ref_4x4(grid_4x4, SI_REFS_DIR / f"{stem}.png")

        types_lines.append(f"{sh} {stem} # SI:{si_name or 'actor'} (SI native 3D HD)")
        built_si_hd += 1

        pending_bg = cand_match_names = [s for _, s in bg_matches]
        manifest_entries.append({
            "shape_id": sh,
            "stem": stem,
            "rel": f"Types/{stem}.png",
            "si_name": si_name,
            "sample_npcs": sample_npcs,
            "logical_cell": logical_cell,
            "orig_height_px": round(median_orig_h, 1),
            "bg_pixel_match_pending": pending_bg,
            "source": "si_native_vga_hd",
            "status": "pending_bg_sync" if pending_bg else "si_hd_sprite_ready",
            "priority": "P1_core_npc" if is_core_npc else "P3_monster",
        })

    SI_TYPES_TXT.write_text("\n".join(types_lines) + "\n", encoding="utf-8")
    SI_MANIFEST_PATH.write_text(json.dumps(manifest_entries, ensure_ascii=False, indent=2), encoding="utf-8")

    print(
        f"[SI Characters] 建置完成！\n"
        f"  - types_si.txt 總條目數: {copied_realistic + built_si_hd}\n"
        f"  - 已直接啟用攝影級高清真人/寫實生物 (與 BG 像素 100% 一致): {copied_realistic}\n"
        f"  - 由 SI 原版 shapes.vga 轉換之高清 3D WalkSheet: {built_si_hd}\n"
        f"  - 略過無雙向行走幀靜態形狀: {skipped_invalid}\n"
        f"  - 輸出對照表: {SI_TYPES_TXT}\n"
        f"  - 輸出圖集目錄: {SI_REALISTIC_DIR}\n"
        f"  - 輸出升級清冊與 4x4 參考圖: {SI_MANIFEST_PATH}"
    )


if __name__ == "__main__":
    build_si_characters()
