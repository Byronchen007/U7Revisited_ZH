#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
將系統可變字型 C:\\Windows\\Fonts\\NotoSansTC-VF.ttf 實例化為靜態 SemiBold (wght=600) TrueType 字型，
讓僅支援靜態 glyf 的 Raylib / stb_truetype 能以清晰飽滿的筆畫渲染繁體中文。
"""

import struct
from pathlib import Path
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont

SRC_VF = Path(r"C:\Windows\Fonts\NotoSansTC-VF.ttf")
OUT_TTF = Path(r"D:\github_games\U7Revisited\Redist\Data\Fonts\NotoSansTC-SemiBold.ttf")


def main():
    OUT_TTF.parent.mkdir(parents=True, exist_ok=True)
    font = TTFont(str(SRC_VF))
    static_font = instantiateVariableFont(font, {"wght": 600})
    static_font.save(str(OUT_TTF))

    # 驗證輸出表頭與 OS/2 字重
    check = TTFont(str(OUT_TTF))
    tables = set(check.keys())
    weight = check["OS/2"].usWeightClass if "OS/2" in check else None
    assert "glyf" in tables, "Missing glyf table"
    assert "fvar" not in tables and "gvar" not in tables, "Variable font tables should be removed"
    assert weight == 600, f"Expected OS/2.usWeightClass == 600, got {weight}"
    print(f"Generated {OUT_TTF} ({OUT_TTF.stat().st_size} bytes), OS/2_weight={weight}, has_glyf={'glyf' in tables}")


if __name__ == "__main__":
    main()
