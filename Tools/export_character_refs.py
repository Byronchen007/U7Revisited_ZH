# -*- coding: utf-8 -*-
"""
掃描全部 100 個原版 WalkSheets（avatar_male, avatar_female 與 98 個 Types/*.png），
量測真實角色身高以計算 logical_cell，偵測重複像素檔，並為每個唯一角色匯出 4x4 姿勢參考表
至 Tools/characters_work/refs/<safe_name>.png，供後續生成寫實真人/真實生物全身行走圖使用。
"""

import hashlib
import json
import os
import numpy as np
from PIL import Image, ImageDraw

REPO_ROOT = r"D:\github_games\U7Revisited"
WALKSHEETS_DIR = os.path.join(REPO_ROOT, "Redist", "Images", "WalkSheets")
PORTRAITS_DIR = os.path.join(REPO_ROOT, "Redist", "Data", "Portraits")
WORK_DIR = os.path.join(REPO_ROOT, "Tools", "characters_work")
REFS_DIR = os.path.join(WORK_DIR, "refs")
MANIFEST_PATH = os.path.join(WORK_DIR, "manifest.json")

REF_CELL = 256
REF_BG = (232, 236, 240, 255)
DIV_COLOR = (196, 202, 210, 255)

# 核心角色真人頭像與造型提示對照表（確保與已生成真人頭像高度一致）
CHARACTER_HINTS = {
    "avatar_male": (
        "heroic blond medieval male warrior (The Avatar) with swept-back shoulder-length golden hair, "
        "steel chainmail arms and legs, burnt-orange/brown leather jerkin over tunic, flowing crimson-red cape",
        "face_0_0.png",
        "human",
    ),
    "avatar_female": (
        "heroic blond medieval woman warrior (The Avatar) with long wavy golden hair, "
        "steel armor boots and bracers, brown-orange leather armor tunic, flowing crimson-red cape",
        "face_0_1.png",
        "human",
    ),
    "iolo": (
        "elderly bearded medieval bard (Iolo) with white hair, full white beard, orange-brown hood/collar scarf, "
        "earth-tan/brown medieval bard tunic and crossbowman boots",
        "face_1_0.png",
        "human",
    ),
    "spark": (
        "young medieval teen boy companion (Spark) with messy blond hair, simple beige/tan medieval peasant tunic and leather boots",
        "face_2_0.png",
        "human",
    ),
    "shamino": (
        "rugged medieval ranger (Shamino) with red bandana headband, brown hair and mustache, green and brown ranger tunic and boots",
        "face_3_0.png",
        "human",
    ),
    "dupre": (
        "noble charismatic medieval paladin knight (Dupre) with brown hair, mustache and short beard, gleaming silver plate armor and red cape",
        "face_4_0.png",
        "human",
    ),
    "jaana": (
        "medieval blonde woman healer/mage (Jaana) wearing a crimson red hooded cloak draped over head and shoulders over light robe",
        "face_5_0.png",
        "human",
    ),
    "lord_british": (
        "regal bearded medieval king (Lord British) wearing golden crown, royal ermine-trimmed deep purple cloak and silver/gold breastplate",
        "face_23_0.png",
        "human",
    ),
    "batlin_403": (
        "stern dark-haired Fellowship leader man (Batlin) with slicked-back dark greying hair, black velvet cloak with gold clasp over beige shirt",
        "face_26_0.png",
        "human",
    ),
    "batlin_482": (
        "stern dark-haired Fellowship leader man (Batlin) with slicked-back dark greying hair, black cloak over beige tunic",
        "face_26_0.png",
        "human",
    ),
}

# 非人類生物與動物關鍵字辨識
CREATURE_STEMS = {
    "alligator": ("realistic live-action Nile alligator / crocodile reptile", "creature"),
    "cat": ("realistic live-action domestic cat", "creature"),
    "cow": ("realistic live-action dairy cow", "creature"),
    "cyclops_380": ("photorealistic giant one-eyed bearded cyclops fantasy monster", "creature"),
    "cyclops_501": ("photorealistic giant one-eyed bearded cyclops warrior monster", "creature"),
    "deer": ("realistic live-action forest deer stag", "creature"),
    "dog": ("realistic live-action medieval hound dog", "creature"),
    "dragon": ("photorealistic epic medieval fantasy winged red/green dragon", "creature"),
    "drake": ("photorealistic lesser winged fantasy drake / small dragon", "creature"),
    "emp_479": ("photorealistic furry golden-brown ape-like Emp forest creature with bright green eyes", "creature"),
    "emp_784": ("photorealistic furry golden-brown ape-like Emp creature with green eyes", "creature"),
    "fox": ("realistic live-action red fox", "creature"),
    "frank_the_fox": ("realistic live-action cunning red fox wearing subtle fantasy look", "creature"),
    "gargoyle_noble": ("photorealistic winged crimson-skinned horned fantasy gargoyle noble wearing loincloth/sash", "creature"),
    "gargoyle_warrior": ("photorealistic winged crimson-skinned horned fantasy gargoyle warrior", "creature"),
    "gargoyle_worker": ("photorealistic horned crimson-skinned winged gargoyle worker", "creature"),
    "wingless_gargoyle": ("photorealistic wingless crimson-skinned horned gargoyle creature", "creature"),
    "ghost_299": ("photorealistic translucent ethereal hooded medieval ghost/spirit", "creature"),
    "ghost_317": ("photorealistic ethereal pale spectral ghost in flowing tattered shroud", "creature"),
    "golem": ("photorealistic cracked grey living stone Golem giant monster with glowing eyes", "creature"),
    "gremlin": ("photorealistic mischievous green-skinned pointed-ear fantasy gremlin creature", "creature"),
    "headless": ("photorealistic grotesque fantasy headless humanoid monster with face/eyes on chest", "creature"),
    "horse": ("realistic live-action medieval riding horse", "creature"),
    "smith_the_horse": ("realistic live-action noble brown/black talking medieval horse with saddle/bridle", "creature"),
    "liche_354": ("photorealistic terrifying undead dark-robed Lich skeleton sorcerer with glowing eyes", "creature"),
    "liche_519": ("photorealistic ancient undead Lich sorcerer in dark tattered robes", "creature"),
    "mouse": ("realistic live-action small brown field mouse", "creature"),
    "sherry_the_mouse": ("realistic live-action cute brown mouse", "creature"),
    "rabbit": ("realistic live-action wild brown rabbit", "creature"),
    "rat": ("realistic live-action giant brown sewer rat", "creature"),
    "scorpion": ("photorealistic giant armored black/brown fantasy scorpion", "creature"),
    "sheep": ("realistic live-action woolly medieval sheep", "creature"),
    "skeleton": ("photorealistic animated undead human skeleton warrior", "creature"),
    "spider": ("photorealistic giant hairy dark forest spider", "creature"),
    "stone_harpie": ("photorealistic winged grey stone harpy fantasy creature with talons", "creature"),
    "the_ferryman": ("photorealistic hooded grim reaper skeletal ferryman in tattered dark cloak", "creature"),
    "three_headed_hydra": ("photorealistic fearsome three-headed serpentine fantasy hydra monster", "creature"),
    "troll_533": ("photorealistic massive mossy-green brute fantasy troll/ogre monster", "creature"),
    "troll_861": ("photorealistic hulking armored fantasy cave troll brute", "creature"),
    "unicorn": ("photorealistic majestic white unicorn with golden spiral horn", "creature"),
    "wisp": ("photorealistic glowing cosmic ethereal violet-blue floating magical Wisp energy sphere", "creature"),
    "wolf": ("realistic live-action timber grey wolf", "creature"),
}


def compute_logical_cell(im: Image.Image) -> tuple[float, int]:
    """量測原版 WalkSheet 中人物實質像素高度，換算當輸出圖填滿 88% 高度時對應的 logical_cell"""
    cell = im.height // 8
    arr = np.array(im.convert("RGBA"))
    heights = []
    # 取 S, SE, E, N 四列各前 4 步計算實質前景高度中位數
    for r in [0, 1, 2, 4]:
        for c in range(min(4, im.width // cell)):
            sub = arr[r * cell : (r + 1) * cell, c * cell : (c + 1) * cell, 3]
            ys, _ = np.where(sub > 20)
            if len(ys) > 0:
                heights.append(int(ys.max() - ys.min() + 1))
    orig_bbox_h = int(np.median(heights)) if heights else int(cell * 0.85)
    # 我們生成的 256x256 格內人物實際高度會固定在約 88% (225px)，故將原實質高度除以 0.88 即得與原版等高之畫布高
    logical_cell = round(max(24.0, orig_bbox_h / 0.88), 2)
    return logical_cell, cell


def hash_sheet_walk4(im: Image.Image) -> str:
    """對前 4 欄的 8 個方向圖做像素 SHA1 雜湊，用於偵測內容完全重覆之 WalkSheet"""
    cell = im.height // 8
    crop = im.convert("RGBA").crop((0, 0, cell * 4, cell * 8))
    return hashlib.sha1(crop.tobytes()).hexdigest()


def build_ref_grid(im: Image.Image, out_path: str):
    """擷取原版 Row [0, 1, 2, 4] × Col [0..3] 組合成 1024x1024 (4x4) 姿勢與外觀參考圖"""
    cell = im.height // 8
    src_rgba = im.convert("RGBA")
    canvas = Image.new("RGBA", (REF_CELL * 4, REF_CELL * 4), REF_BG)

    src_rows = [0, 1, 2, 4]  # South, South-East, East, North
    for out_r, src_r in enumerate(src_rows):
        for c in range(4):
            sub = src_rgba.crop((c * cell, src_r * cell, (c + 1) * cell, (src_r + 1) * cell))
            arr = np.array(sub)
            ys, xs = np.where(arr[:, :, 3] > 20)
            tile = Image.new("RGBA", (REF_CELL, REF_CELL), REF_BG)
            if len(ys) > 0:
                tight = sub.crop((int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1))
                tw, th = tight.size
                scale = min((REF_CELL * 0.72) / tw, (REF_CELL * 0.72) / th)
                nw = max(1, int(round(tw * scale)))
                nh = max(1, int(round(th * scale)))
                scaled = tight.resize((nw, nh), Image.Resampling.NEAREST)
                px = (REF_CELL - nw) // 2
                py = REF_CELL - 32 - nh
                tile.paste(scaled, (px, max(20, py)), scaled)
            canvas.paste(tile, (c * REF_CELL, out_r * REF_CELL))

    draw = ImageDraw.Draw(canvas)
    for k in range(1, 4):
        draw.line([(k * REF_CELL, 0), (k * REF_CELL, REF_CELL * 4)], fill=DIV_COLOR, width=2)
        draw.line([(0, k * REF_CELL), (REF_CELL * 4, k * REF_CELL)], fill=DIV_COLOR, width=2)

    canvas.convert("RGB").save(out_path, format="PNG")


def main():
    os.makedirs(REFS_DIR, exist_ok=True)
    os.makedirs(os.path.join(WORK_DIR, "gen"), exist_ok=True)

    rel_paths = ["avatar_male.png", "avatar_female.png"]
    types_dir = os.path.join(WALKSHEETS_DIR, "Types")
    for fname in sorted(os.listdir(types_dir)):
        if fname.endswith(".png"):
            rel_paths.append(f"Types/{fname}")

    seen_hashes = {}
    manifest = []

    for idx, rel in enumerate(rel_paths, start=1):
        full_path = os.path.join(WALKSHEETS_DIR, rel.replace("/", os.sep))
        stem = os.path.splitext(os.path.basename(rel))[0]
        im = Image.open(full_path)

        logical_cell, orig_cell = compute_logical_cell(im)
        h = hash_sheet_walk4(im)
        dup_of = seen_hashes.get(h)
        if not dup_of:
            seen_hashes[h] = rel

        safe_name = stem
        ref_path = os.path.join(REFS_DIR, f"{safe_name}.png")
        if not dup_of:
            build_ref_grid(im, ref_path)

        portrait_file = None
        desc = None
        kind = "human"
        if stem in CHARACTER_HINTS:
            desc, pfile, kind = CHARACTER_HINTS[stem]
            ppath = os.path.join(PORTRAITS_DIR, pfile)
            if os.path.exists(ppath):
                portrait_file = ppath
        elif stem in CREATURE_STEMS:
            desc, kind = CREATURE_STEMS[stem]
        else:
            clean = stem.replace("_", " ")
            desc = f"photorealistic medieval fantasy live-action character ({clean}) matching exact clothing, armor, hair and colors in the reference sprite"

        manifest.append(
            {
                "index": idx,
                "rel": rel,
                "stem": stem,
                "orig_cell": orig_cell,
                "logical_cell": logical_cell,
                "kind": kind,
                "duplicate_of": dup_of,
                "ref_path": ref_path if not dup_of else None,
                "portrait_path": portrait_file,
                "description": desc,
            }
        )

    with open(MANIFEST_PATH, "w", encoding="utf-8") as f:
        json.dump(manifest, f, ensure_ascii=False, indent=2)

    unique_cnt = sum(1 for m in manifest if not m["duplicate_of"])
    dup_cnt = len(manifest) - unique_cnt
    print(f"Scanned {len(manifest)} WalkSheets ({unique_cnt} unique, {dup_cnt} exact duplicates).")
    print(f"Generated {unique_cnt} 4x4 reference sheets in {REFS_DIR}")
    print(f"Manifest written to {MANIFEST_PATH}")


if __name__ == "__main__":
    main()
