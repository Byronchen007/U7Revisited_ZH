"""產生 Ultima VII（Black Gate 與 Serpent Isle）原版與轉換後頭像對比圖集及互動檢索頁。"""

from __future__ import annotations

import html
import json
import math
import os
import re
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, List, Optional, Tuple

from PIL import Image, ImageDraw, ImageFont

# 專案根目錄與輸出目錄
REPO_ROOT = Path(r"D:\github_games\U7Revisited")
OUT_ROOT = REPO_ROOT / "Tools" / "face_comparison"

# 版面尺寸與色彩常數
BG_CANVAS = (22, 25, 32)       # #161920 畫布底色
BG_CARD = (34, 38, 49)         # #222631 卡片底色
BORDER_CARD = (54, 60, 77)     # #363C4D 卡片邊框
BG_SLOT = (20, 23, 29)         # #14171D 頭像凹槽底色
BORDER_SLOT = (44, 49, 64)     # 凹槽邊框
COLOR_YELLOW = (250, 204, 21)  # 亮黃標題文字
COLOR_SUB = (203, 213, 225)    # 淡灰角色名稱
COLOR_TITLE = (241, 245, 249)  # 頁首主標題
COLOR_ARROW = (148, 163, 184)  # 箭頭與次要說明

CARD_W = 360
CARD_H = 214
SLOT_SIZE = 148
INNER_MAX = 140
COLS = 4
ROWS_PER_PAGE = 6
GAP_X = 16
GAP_Y = 16
MARGIN_X = 24
MARGIN_Y = 24
HEADER_H = 64

FACE_PATTERN = re.compile(r"^face_(\d+)_(\d+)\.png$", re.IGNORECASE)


@dataclass(frozen=True)
class FacePair:
    """單一頭像配對紀錄。"""

    shape: int
    frame: int
    filename: str
    role: str
    short_role: str
    orig_path: Optional[Path]
    conv_path: Optional[Path]


@dataclass(frozen=True)
class DatasetConfig:
    """資料集（SI 或 BG）設定。"""

    key: str
    display_name: str
    orig_dir: Path
    conv_dir: Path
    manifest_path: Path
    out_subdir: str
    file_prefix: str


def load_font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
    """依序嘗試載入支援繁體中文的 Windows 系統字型。"""
    candidates = (
        [
            r"C:\Windows\Fonts\msjhbd.ttc",
            r"C:\Windows\Fonts\msjh.ttc",
            r"C:\Windows\Fonts\segoeuib.ttf",
            r"C:\Windows\Fonts\arialbd.ttf",
        ]
        if bold
        else [
            r"C:\Windows\Fonts\msjh.ttc",
            r"C:\Windows\Fonts\msjhbd.ttc",
            r"C:\Windows\Fonts\segoeui.ttf",
            r"C:\Windows\Fonts\arial.ttf",
        ]
    )
    for font_path in candidates:
        if os.path.exists(font_path):
            try:
                return ImageFont.truetype(font_path, size=size)
            except OSError:
                continue
    return ImageFont.load_default()


def extract_short_role(role: str) -> str:
    """從 manifest 的 role 欄位擷取左括號前的精簡顯示名稱。"""
    if not role:
        return "(未知角色)"
    head = role.split("(", 1)[0].strip()
    return head if head else role.strip()


def truncate_text(draw: ImageDraw.ImageDraw, text: str, font: ImageFont.ImageFont, max_w: int) -> str:
    """依像素寬度截斷過長字串並加上省略號。"""
    if draw.textlength(text, font=font) <= max_w:
        return text
    ellipsis = "..."
    trimmed = text
    while trimmed and draw.textlength(trimmed + ellipsis, font=font) > max_w:
        trimmed = trimmed[:-1]
    return (trimmed + ellipsis) if trimmed else ellipsis


def load_dataset_pairs(cfg: DatasetConfig) -> Tuple[List[FacePair], List[str]]:
    """讀取 manifest 與左右目錄，彙整依 (shape, frame) 排序的配對清單與缺漏警示。"""
    role_map: Dict[str, str] = {}
    if cfg.manifest_path.exists():
        manifest_data = json.loads(cfg.manifest_path.read_text(encoding="utf-8"))
        for item in manifest_data:
            fname = item.get("filename")
            if fname:
                role_map[fname] = item.get("role", "")

    orig_files = {p.name: p for p in cfg.orig_dir.glob("*.png") if FACE_PATTERN.match(p.name)}
    conv_files = {p.name: p for p in cfg.conv_dir.glob("*.png") if FACE_PATTERN.match(p.name)}

    all_names = sorted(
        set(orig_files.keys()) | set(conv_files.keys()),
        key=lambda name: tuple(int(x) for x in FACE_PATTERN.match(name).groups()),  # type: ignore[union-attr]
    )

    pairs: List[FacePair] = []
    warnings: List[str] = []
    for name in all_names:
        m = FACE_PATTERN.match(name)
        assert m is not None
        shape_id, frame_id = int(m.group(1)), int(m.group(2))
        orig_p = orig_files.get(name)
        conv_p = conv_files.get(name)
        if orig_p is None:
            warnings.append(f"[{cfg.key}] 缺少原版圖檔: {name}")
        if conv_p is None:
            warnings.append(f"[{cfg.key}] 缺少轉換後圖檔: {name}")
        full_role = role_map.get(name, f"Shape {shape_id} Frame {frame_id}")
        pairs.append(
            FacePair(
                shape=shape_id,
                frame=frame_id,
                filename=name,
                role=full_role,
                short_role=extract_short_role(full_role),
                orig_path=orig_p,
                conv_path=conv_p,
            )
        )
    return pairs, warnings


def resize_into_slot(img_path: Optional[Path], resample: Image.Resampling) -> Optional[Image.Image]:
    """等比縮放圖片至凹槽尺寸內，確保像素與比例不變形。"""
    if img_path is None or not img_path.exists():
        return None
    with Image.open(img_path) as im:
        rgba = im.convert("RGBA")
        w, h = rgba.size
        if w <= 0 or h <= 0:
            return None
        scale = min(INNER_MAX / w, INNER_MAX / h)
        new_w = max(1, int(round(w * scale)))
        new_h = max(1, int(round(h * scale)))
        return rgba.resize((new_w, new_h), resample=resample)


def draw_badge(
    canvas: Image.Image,
    draw: ImageDraw.ImageDraw,
    x: int,
    y: int,
    label: str,
    bg_rgba: Tuple[int, int, int, int],
    font: ImageFont.ImageFont,
) -> None:
    """在凹槽左上角繪製半透明圖層標籤徽章。"""
    bbox = draw.textbbox((0, 0), label, font=font)
    tw = bbox[2] - bbox[0]
    th = bbox[3] - bbox[1]
    pad_x, pad_y = 6, 3
    bw = tw + pad_x * 2
    bh = th + pad_y * 2 + 2
    overlay = Image.new("RGBA", (bw, bh), bg_rgba)
    canvas.paste(overlay, (x, y), overlay)
    draw.text((x + pad_x, y + pad_y - bbox[1]), label, font=font, fill=(248, 250, 252))


def draw_card(
    canvas: Image.Image,
    draw: ImageDraw.ImageDraw,
    pair: FacePair,
    x0: int,
    y0: int,
    fonts: Dict[str, ImageFont.ImageFont],
) -> None:
    """於畫布指定位置繪製單張原版 vs. 轉換後頭像對比卡片。"""
    draw.rounded_rectangle(
        [x0, y0, x0 + CARD_W - 1, y0 + CARD_H - 1],
        radius=8,
        fill=BG_CARD,
        outline=BORDER_CARD,
        width=1,
    )

    # 頂部文字區（高 42 px）
    stem = pair.filename[:-4]
    title_text = f"{stem}  (#{pair.shape})"
    draw.text((x0 + 12, y0 + 6), title_text, font=fonts["id"], fill=COLOR_YELLOW)
    role_text = truncate_text(draw, pair.short_role, fonts["role"], CARD_W - 24)
    draw.text((x0 + 12, y0 + 25), role_text, font=fonts["role"], fill=COLOR_SUB)

    # 左右凹槽位置（卡片寬 360，兩槽寬各 148，左右邊距 12，中央留 40 px 放箭頭）
    slot_y = y0 + 56
    left_x = x0 + 12
    right_x = x0 + CARD_W - 12 - SLOT_SIZE

    for sx, img_path, resample, label, badge_col in (
        (left_x, pair.orig_path, Image.Resampling.NEAREST, "原版", (15, 23, 42, 205)),
        (right_x, pair.conv_path, Image.Resampling.LANCZOS, "轉換後", (21, 94, 117, 215)),
    ):
        draw.rectangle(
            [sx, slot_y, sx + SLOT_SIZE - 1, slot_y + SLOT_SIZE - 1],
            fill=BG_SLOT,
            outline=BORDER_SLOT,
            width=1,
        )
        resized = resize_into_slot(img_path, resample)
        if resized is not None:
            px = sx + (SLOT_SIZE - resized.width) // 2
            py = slot_y + (SLOT_SIZE - resized.height) // 2
            canvas.paste(resized, (px, py), resized)
        else:
            miss_w = draw.textlength("缺檔", font=fonts["role"])
            draw.text((sx + (SLOT_SIZE - miss_w) / 2, slot_y + SLOT_SIZE / 2 - 8), "缺檔", font=fonts["role"], fill=(248, 113, 113))
        draw_badge(canvas, draw, sx + 4, slot_y + 4, label, badge_col, fonts["badge"])

    # 中央轉換箭頭
    arrow_cx = x0 + CARD_W // 2
    arrow_cy = slot_y + SLOT_SIZE // 2
    aw = draw.textlength("→", font=fonts["arrow"])
    draw.text((arrow_cx - aw / 2, arrow_cy - 13), "→", font=fonts["arrow"], fill=COLOR_ARROW)


def render_grid_image(
    pairs: List[FacePair],
    title: str,
    subtitle: str,
    out_path: Path,
    fonts: Dict[str, ImageFont.ImageFont],
) -> None:
    """將指定的卡片清單排版繪製並儲存為高解析 PNG 圖表。"""
    rows = max(1, math.ceil(len(pairs) / COLS))
    img_w = MARGIN_X * 2 + COLS * CARD_W + (COLS - 1) * GAP_X
    img_h = HEADER_H + MARGIN_Y + rows * CARD_H + (rows - 1) * GAP_Y + MARGIN_Y

    canvas = Image.new("RGBA", (img_w, img_h), BG_CANVAS + (255,))
    draw = ImageDraw.Draw(canvas)

    # 繪製頁首標題列
    draw.rectangle([0, 0, img_w, HEADER_H], fill=(28, 32, 43))
    draw.line([(0, HEADER_H), (img_w, HEADER_H)], fill=BORDER_CARD, width=2)
    draw.text((MARGIN_X, 16), title, font=fonts["header"], fill=COLOR_TITLE)
    sub_w = draw.textlength(subtitle, font=fonts["subhead"])
    draw.text((img_w - MARGIN_X - sub_w, 22), subtitle, font=fonts["subhead"], fill=COLOR_ARROW)

    for idx, pair in enumerate(pairs):
        r = idx // COLS
        c = idx % COLS
        x0 = MARGIN_X + c * (CARD_W + GAP_X)
        y0 = HEADER_H + MARGIN_Y + r * (CARD_H + GAP_Y)
        draw_card(canvas, draw, pair, x0, y0, fonts)

    out_path.parent.mkdir(parents=True, exist_ok=True)
    canvas.convert("RGB").save(out_path, format="PNG", optimize=True)


def generate_html_gallery(
    datasets_pairs: Dict[str, Tuple[DatasetConfig, List[FacePair]]],
    out_html: Path,
) -> None:
    """輸出可離線直接於瀏覽器檢視與搜尋的互動式 HTML 對照圖鑑。"""
    payload = {}
    for key, (cfg, pairs) in datasets_pairs.items():
        items = []
        for p in pairs:
            orig_rel = os.path.relpath(p.orig_path, out_html.parent).replace("\\", "/") if p.orig_path else ""
            conv_rel = os.path.relpath(p.conv_path, out_html.parent).replace("\\", "/") if p.conv_path else ""
            items.append(
                {
                    "id": p.filename[:-4],
                    "filename": p.filename,
                    "shape": p.shape,
                    "frame": p.frame,
                    "role": p.role,
                    "shortRole": p.short_role,
                    "orig": orig_rel,
                    "conv": conv_rel,
                }
            )
        payload[key] = {
            "name": cfg.display_name,
            "count": len(items),
            "items": items,
        }

    json_blob = json.dumps(payload, ensure_ascii=False)
    html_text = f"""<!DOCTYPE html>
<html lang="zh-Hant">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Ultima VII 原版與轉換後 Face 頭像對應圖鑑</title>
  <style>
    :root {{
      color-scheme: dark;
      --bg: #111318;
      --panel: #1b1f29;
      --card: #222631;
      --slot: #14171d;
      --border: #363c4d;
      --text: #f1f5f9;
      --muted: #94a3b8;
      --accent: #facc15;
      --blue: #38bdf8;
    }}
    * {{ box-sizing: border-box; }}
    body {{
      margin: 0;
      font-family: "Microsoft JhengHei", "Segoe UI", sans-serif;
      background: var(--bg);
      color: var(--text);
    }}
    header {{
      position: sticky;
      top: 0;
      z-index: 10;
      background: rgba(27, 31, 41, 0.96);
      backdrop-filter: blur(8px);
      border-bottom: 1px solid var(--border);
      padding: 14px 24px;
      display: flex;
      flex-wrap: wrap;
      gap: 12px;
      align-items: center;
      justify-content: space-between;
    }}
    .title-group h1 {{
      margin: 0;
      font-size: 18px;
      color: var(--text);
    }}
    .title-group p {{
      margin: 4px 0 0;
      font-size: 12px;
      color: var(--muted);
    }}
    .controls {{
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      align-items: center;
    }}
    button.tab {{
      border: 1px solid var(--border);
      background: var(--card);
      color: var(--text);
      padding: 8px 14px;
      border-radius: 6px;
      cursor: pointer;
      font-size: 14px;
      font-weight: 600;
    }}
    button.tab.active {{
      background: #1e3a5f;
      border-color: var(--blue);
      color: #fff;
    }}
    input.search {{
      width: 280px;
      padding: 8px 12px;
      border-radius: 6px;
      border: 1px solid var(--border);
      background: var(--slot);
      color: var(--text);
      font-size: 14px;
      outline: none;
    }}
    input.search:focus {{ border-color: var(--blue); }}
    .stats {{
      font-size: 13px;
      color: var(--muted);
      min-width: 110px;
      text-align: right;
    }}
    main {{
      padding: 20px 24px 48px;
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(340px, 1fr));
      gap: 16px;
    }}
    .card {{
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 10px 12px 12px;
    }}
    .card-head {{
      margin-bottom: 8px;
    }}
    .card-id {{
      font-weight: 700;
      color: var(--accent);
      font-size: 14px;
    }}
    .card-role {{
      font-size: 12px;
      color: var(--muted);
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
      margin-top: 2px;
    }}
    .slots {{
      display: grid;
      grid-template-columns: 1fr 24px 1fr;
      align-items: center;
      gap: 4px;
    }}
    .slot {{
      position: relative;
      height: 150px;
      background: var(--slot);
      border: 1px solid #2c3140;
      border-radius: 4px;
      display: flex;
      align-items: center;
      justify-content: center;
      overflow: hidden;
    }}
    .slot img {{
      max-width: 140px;
      max-height: 140px;
      object-fit: contain;
    }}
    .slot img.pixelated {{
      width: 124px;
      height: 124px;
      image-rendering: pixelated;
    }}
    .badge {{
      position: absolute;
      top: 5px;
      left: 5px;
      font-size: 11px;
      padding: 2px 6px;
      border-radius: 4px;
      background: rgba(15, 23, 42, 0.85);
      color: #f8fafc;
    }}
    .badge.conv {{ background: rgba(21, 94, 117, 0.9); }}
    .arrow {{
      text-align: center;
      color: var(--muted);
      font-size: 18px;
      font-weight: bold;
    }}
  </style>
</head>
<body>
  <header>
    <div class="title-group">
      <h1>Ultima VII Face 頭像對應圖鑑（原版 VGA ↔ 真人寫實 HD）</h1>
      <p>支援依 face 編號、Shape ID、角色名稱（如 Dupre、Iolo、Batlin、Cantra、Avatar）即時檢索</p>
    </div>
    <div class="controls">
      <button class="tab active" data-tab="SI">Serpent Isle (178)</button>
      <button class="tab" data-tab="BG">Black Gate (296)</button>
      <input id="searchBox" class="search" type="search" placeholder="搜尋 face_3_0 / Dupre / Batlin / 211..." />
      <div id="stats" class="stats"></div>
    </div>
  </header>
  <main id="grid"></main>

  <script>
    const DATA = {json_blob};
    let currentTab = "SI";
    const grid = document.getElementById("grid");
    const stats = document.getElementById("stats");
    const searchBox = document.getElementById("searchBox");

    function render() {{
      const ds = DATA[currentTab];
      const q = searchBox.value.trim().toLowerCase();
      const filtered = ds.items.filter(it => {{
        if (!q) return true;
        return (
          it.id.toLowerCase().includes(q) ||
          String(it.shape) === q ||
          it.role.toLowerCase().includes(q)
        );
      }});
      stats.textContent = `顯示 ${{filtered.length}} / ${{ds.count}} 組`;
      const htmlParts = filtered.map(it => `
        <article class="card" title="${{escapeHtml(it.role)}}">
          <div class="card-head">
            <div class="card-id">${{it.id}} <span style="color:#94a3b8;font-weight:400">(Shape #${{it.shape}}, Frame ${{it.frame}})</span></div>
            <div class="card-role">${{escapeHtml(it.role)}}</div>
          </div>
          <div class="slots">
            <div class="slot">
              <span class="badge">原版</span>
              ${{it.orig ? `<img class="pixelated" src="${{it.orig}}" alt="${{it.id}} orig" loading="lazy" />` : "<span>缺檔</span>"}}
            </div>
            <div class="arrow">→</div>
            <div class="slot">
              <span class="badge conv">轉換後</span>
              ${{it.conv ? `<img src="${{it.conv}}" alt="${{it.id}} hd" loading="lazy" />` : "<span>缺檔</span>"}}
            </div>
          </div>
        </article>
      `);
      grid.innerHTML = htmlParts.join("");
    }}

    function escapeHtml(str) {{
      return str
        .replaceAll("&", "&amp;")
        .replaceAll("<", "&lt;")
        .replaceAll(">", "&gt;")
        .replaceAll('"', "&quot;");
    }}

    document.querySelectorAll("button.tab").forEach(btn => {{
      btn.addEventListener("click", () => {{
        document.querySelectorAll("button.tab").forEach(b => b.classList.remove("active"));
        btn.classList.add("active");
        currentTab = btn.dataset.tab;
        render();
      }});
    }});

    searchBox.addEventListener("input", render);
    render();
  </script>
</body>
</html>
"""
    out_html.parent.mkdir(parents=True, exist_ok=True)
    out_html.write_text(html_text, encoding="utf-8")


def main() -> int:
    """主進入點：生成 SI 與 BG 分頁圖、總覽長圖及互動檢索 HTML。"""
    configs = [
        DatasetConfig(
            key="SI",
            display_name="Ultima VII Part Two: Serpent Isle (蛇島)",
            orig_dir=REPO_ROOT / "Tools" / "si_portraits_work" / "orig",
            conv_dir=REPO_ROOT / "Redist" / "Data" / "Portraits_SI",
            manifest_path=REPO_ROOT / "Tools" / "si_portraits_work" / "manifest_si_portraits.json",
            out_subdir="SI",
            file_prefix="SI_face_compare",
        ),
        DatasetConfig(
            key="BG",
            display_name="Ultima VII: The Black Gate (黑門)",
            orig_dir=REPO_ROOT / "Tools" / "portraits_work" / "orig",
            conv_dir=REPO_ROOT / "Redist" / "Data" / "Portraits",
            manifest_path=REPO_ROOT / "Tools" / "portraits_work" / "manifest.json",
            out_subdir="BG",
            file_prefix="BG_face_compare",
        ),
    ]

    fonts = {
        "header": load_font(22, bold=True),
        "subhead": load_font(14, bold=False),
        "id": load_font(14, bold=True),
        "role": load_font(12, bold=False),
        "badge": load_font(11, bold=True),
        "arrow": load_font(22, bold=True),
    }

    all_warnings: List[str] = []
    gallery_data: Dict[str, Tuple[DatasetConfig, List[FacePair]]] = {}
    per_page = COLS * ROWS_PER_PAGE

    for cfg in configs:
        pairs, warnings = load_dataset_pairs(cfg)
        all_warnings.extend(warnings)
        paired_count = sum(1 for p in pairs if p.orig_path and p.conv_path)
        missing_count = len(pairs) - paired_count
        print(f"{cfg.key}: {paired_count} / {len(pairs)} paired, missing={missing_count}")

        out_dir = OUT_ROOT / cfg.out_subdir
        total_pages = max(1, math.ceil(len(pairs) / per_page))
        for page_idx in range(total_pages):
            chunk = pairs[page_idx * per_page : (page_idx + 1) * per_page]
            page_num = page_idx + 1
            page_path = out_dir / f"{cfg.file_prefix}_page_{page_num:02d}.png"
            render_grid_image(
                chunk,
                title=f"{cfg.display_name} — 原版與轉換後頭像對應圖（第 {page_num} / {total_pages} 頁）",
                subtitle=f"本頁 {len(chunk)} 組 | 總計 {len(pairs)} 組",
                out_path=page_path,
                fonts=fonts,
            )

        all_path = out_dir / f"{cfg.file_prefix}_all.png"
        render_grid_image(
            pairs,
            title=f"{cfg.display_name} — 全數原版與轉換後頭像總覽",
            subtitle=f"共 {len(pairs)} 組 | 4 列並列",
            out_path=all_path,
            fonts=fonts,
        )
        print(f"{cfg.key}: 已寫出 {total_pages} 張分頁 PNG 與總覽長圖 {all_path.name}")
        gallery_data[cfg.key] = (cfg, pairs)

    html_path = OUT_ROOT / "face_comparison.html"
    generate_html_gallery(gallery_data, html_path)
    print(f"HTML written: {html_path.name}")

    if all_warnings:
        for w in all_warnings:
            print("WARNING:", w)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
