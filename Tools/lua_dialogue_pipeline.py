#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
U7Revisited Lua 腳本對話提取與繁體中文回填工具。
- 精準進行 Lua 詞法分析（略過註解、系統/資源字串與魔法咒語）。
- 保證同檔內的三位一體選項關鍵字（add_answer / cmps / == / remove_answer）共用同一翻譯 ID。
- 內建 Translation_Guide_zh-TW.md 固定關鍵字字典自動套用。
- 支援 extract 與 apply（單檔或 --all）。
"""

import argparse
import json
import os
import re
import sys
from pathlib import Path

U7R_ROOT = Path(r"D:\github_games\U7Revisited")
SCRIPTS_SRC_DIR = U7R_ROOT / "Redist" / "Data" / "Scripts"
SCRIPTS_ZH_DIR = U7R_ROOT / "Redist" / "Data" / "Localization" / "zh-TW" / "Scripts"
WORK_DIR = U7R_ROOT / "Tools" / "translation_work"
EXTRACTED_DIR = WORK_DIR / "extracted"
TRANSLATED_DIR = WORK_DIR / "translated"
BATCHES_FILE = WORK_DIR / "batches.json"

# 已手工翻譯或特殊處理需略過的腳本（盧恩符文木牌與 DOS 點陣字型銘牌／墓碑必須保持原英文；純系統狀態機檔不翻譯）
SKIP_FILES = {
    "global_flags_and_constants.lua",
    "u7_engine_api.lua",
    "compat_aliases.lua",
    "utility_intro_iolo.lua",
    "npc_iolo_0001.lua",
    "utility_intro_finnigan.lua",
    "npc_petre_0011.lua",
    "utility_shop_1051.lua",
    "utility_shop_1052.lua",
    "utility_milord_milady_1033.lua",
    "utility_select_party_member_1038.lua",
    "utility_select_party_member_leader_1037.lua",
    "object_sign_0379.lua",
    "object_sign_0820.lua",
    "object_tombstone_0715.lua",
    "activity_sew.lua",
    "activity_talk.lua",
    "mech_black_gate_prisms_0814.lua",
    "object_align_shape_577_0981.lua",
    "object_schedule_outside_hours_0763.lua",
    "utility_event_0454.lua",
    "utility_remove_npc_from_party_1087.lua",
    "utility_spellteleport_0313.lua",
    "utility_spellteleport_0342.lua",
    "utility_spellteleport_0343.lua",
    "utility_spellteleport_0348.lua",
    "utility_spellteleport_0372.lua",
    "utility_spellteleport_0382.lua",
}

# 來自 Docs/Translation_Guide_zh-TW.md 的全域固定關鍵字（精確比對，大小寫敏感為主並含常見變體）
FIXED_KEYWORDS = {
    "name": "姓名",
    "job": "職業",
    "bye": "告辭",
    "Bye": "告辭",
    "heal": "治療",
    "spells": "法術",
    "reagents": "藥材",
    "potions": "藥水",
    "cure poison": "解毒",
    "resurrect": "復活",
    "food": "食物",
    "drink": "飲料",
    "room": "房間",
    "buy": "買賣",
    "sell": "販售",
    "nothing": "再看看",
    "none": "再看看",
    "yes": "是",
    "no": "否",
    "Yes": "是",
    "No": "否",
    "Fellowship": "友誼會",
    "Avatar": "聖者",
    "Lord British": "不列顛王",
    "Britannia": "不列顛尼亞",
    "Sosaria": "索沙利亞",
    "murder": "謀殺案",
    "murders": "謀殺案",
    "Moongate": "月之門",
    "Moongates": "月之門",
    "Orb of the Moons": "月之寶珠",
    "Blackrock": "黑石",
    "blackrock": "黑石",
    "The Black Gate": "黑月之門",
    "Guardian": "守護者",
    "The Guardian": "守護者",
    "Empath Abbey": "共情修道院",
    "Meditation Retreat": "冥想靜修院",
    "leave": "離隊",
    "join": "入隊",
    "gargoyles": "石像鬼",
    "Gargoyles": "石像鬼",
    "philosophy": "理念",
    "Triad": "三位一體",
    "Black Pearl": "黑珍珠",
    "black pearl": "黑珍珠",
    "Blood Moss": "血苔",
    "blood moss": "血苔",
    "Nightshade": "龍葵",
    "nightshade": "龍葵",
    "Mandrake Root": "曼陀羅根",
    "mandrake root": "曼陀羅根",
    "Garlic": "大蒜",
    "garlic": "大蒜",
    "Ginseng": "人蔘",
    "ginseng": "人蔘",
    "Spider Silk": "蜘蛛絲",
    "spider silk": "蜘蛛絲",
    "Sulfurous Ash": "硫磺灰",
    "sulfurous ash": "硫磺灰",
    "equipment": "裝備",
    "spellbook": "法術書",
    "aid": "援助",
    "rumble": "震動",
    "train": "訓練",
}

RUNIC_WORDS = {
    "an", "bet", "corp", "des", "ex", "flam", "grav", "hur", "in", "jux",
    "kal", "lor", "mani", "nox", "ort", "por", "quas", "rel", "sanct",
    "tym", "uus", "vas", "wis", "xen", "ylem", "zu", "oort",
}

DIALOG_FUNCS = {
    "add_dialogue",
    "add_verses",
    "second_speaker",
    "ask_yes_no",
    "ask_number",
    "open_book",
    "bark",
    "bark_npc",
    "bark_bake",
    "bark_random",
    "display_message",
    "say",
    "say_with_newline",
    "item_say",
    "npc_bark",
    "utility_apply_value_action_1022",
    "utility_apply_value_action_alt_1023",
    "utility_check_status_add_container_1075",
    "execute_usecode_array",
}

KEYWORD_FUNCS = {
    "add_answer",
    "remove_answer",
    "cmps",
    "ask_answer",
}

MIXED_PROMPT_LIST_FUNCS = {
    "ask_multiple_choice",
    "get_purchase_option",
}

IGNORE_CALL_FUNCS = {
    "debug_print",
    "debug_npc",
    "console_log",
    "print",
    "error",
    "require",
    "type",
    "call_script",
    "LoadScript",
    "set_model_animation_frame",
    "play_sound_effect",
    "play_looping_sound_effect",
    "set_schedule_type",
}

LUA_TYPE_NAMES = {
    "table", "string", "number", "boolean", "nil", "function", "userdata", "thread"
}


class Token:
    __slots__ = ("kind", "text", "value", "start", "end")

    def __init__(self, kind, text, start, end, value=None):
        self.kind = kind
        self.text = text
        self.start = start
        self.end = end
        self.value = value


def unescape_lua_string(raw_body: str, quote: str) -> str:
    # 將 Lua 短字串內容轉為實際文字值供翻譯閱讀
    out = []
    i = 0
    n = len(raw_body)
    while i < n:
        ch = raw_body[i]
        if ch != "\\":
            out.append(ch)
            i += 1
            continue
        i += 1
        if i >= n:
            break
        esc = raw_body[i]
        if esc == "n":
            out.append("\n")
            i += 1
        elif esc == "r":
            out.append("\r")
            i += 1
        elif esc == "t":
            out.append("\t")
            i += 1
        elif esc == "\\":
            out.append("\\")
            i += 1
        elif esc == '"':
            out.append('"')
            i += 1
        elif esc == "'":
            out.append("'")
            i += 1
        elif esc == "a":
            out.append("\a")
            i += 1
        elif esc == "b":
            out.append("\b")
            i += 1
        elif esc == "f":
            out.append("\f")
            i += 1
        elif esc == "v":
            out.append("\v")
            i += 1
        elif esc == "\n":
            out.append("\n")
            i += 1
        elif esc == "z":
            i += 1
            while i < n and raw_body[i] in " \t\r\n":
                i += 1
        elif esc == "x" and i + 2 < n:
            hex_part = raw_body[i + 1:i + 3]
            try:
                out.append(chr(int(hex_part, 16)))
                i += 3
            except ValueError:
                out.append("\\x")
                i += 1
        elif esc.isdigit():
            digits = esc
            j = i + 1
            while j < n and len(digits) < 3 and raw_body[j].isdigit():
                digits += raw_body[j]
                j += 1
            out.append(chr(int(digits) & 0xFF))
            i = j
        else:
            out.append(esc)
            i += 1
    return "".join(out)


def escape_lua_double_quoted(text: str) -> str:
    # 嚴格跳脫成合法的 Lua 雙引號字串常值
    out = ['"']
    for ch in text:
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif ch == "\r":
            out.append("\\r")
        elif ch == "\t":
            out.append("\\t")
        elif ch == "\0":
            out.append("\\0")
        else:
            out.append(ch)
    out.append('"')
    return "".join(out)


def tokenize_lua(src: str):
    tokens = []
    i = 0
    n = len(src)

    def match_long_bracket(pos: int):
        if pos >= n or src[pos] != "[":
            return None
        eq = 0
        j = pos + 1
        while j < n and src[j] == "=":
            eq += 1
            j += 1
        if j < n and src[j] == "[":
            close_pat = "]" + ("=" * eq) + "]"
            end_idx = src.find(close_pat, j + 1)
            if end_idx == -1:
                return (j + 1, n, n)
            return (j + 1, end_idx, end_idx + len(close_pat))
        return None

    while i < n:
        ch = src[i]
        if ch in " \t\r\n":
            i += 1
            continue

        # 註解
        if ch == "-" and i + 1 < n and src[i + 1] == "-":
            lb = match_long_bracket(i + 2)
            if lb is not None:
                _, _, end_pos = lb
                i = end_pos
            else:
                nl = src.find("\n", i + 2)
                i = n if nl == -1 else nl + 1
            continue

        # 長字串 [[...]]
        if ch == "[":
            lb = match_long_bracket(i)
            if lb is not None:
                c_start, c_end, end_pos = lb
                body = src[c_start:c_end]
                if body.startswith("\n"):
                    body = body[1:]
                elif body.startswith("\r\n"):
                    body = body[2:]
                tokens.append(Token("STRING", src[i:end_pos], i, end_pos, body))
                i = end_pos
                continue

        # 短字串 "..." 或 '...'
        if ch in ('"', "'"):
            quote = ch
            j = i + 1
            while j < n:
                c = src[j]
                if c == "\\":
                    j += 2
                    continue
                if c == quote:
                    j += 1
                    break
                j += 1
            raw = src[i:j]
            body = src[i + 1:j - 1] if j > i + 1 and src[j - 1] == quote else src[i + 1:j]
            tokens.append(Token("STRING", raw, i, j, unescape_lua_string(body, quote)))
            i = j
            continue

        # 識別符或關鍵字
        if ch.isalpha() or ch == "_":
            j = i + 1
            while j < n and (src[j].isalnum() or src[j] == "_"):
                j += 1
            tokens.append(Token("IDENT", src[i:j], i, j))
            i = j
            continue

        # 數字
        if ch.isdigit() or (ch == "." and i + 1 < n and src[i + 1].isdigit()):
            j = i + 1
            while j < n and (src[j].isalnum() or src[j] in "._"):
                j += 1
            tokens.append(Token("NUMBER", src[i:j], i, j))
            i = j
            continue

        # 雙字元與單字元運算子
        if i + 1 < n and src[i:i + 2] in ("==", "~=", "<=", ">=", "..", "::", "//"):
            tokens.append(Token("OP", src[i:i + 2], i, i + 2))
            i += 2
        else:
            tokens.append(Token("OP", ch, i, i + 1))
            i += 1

    return tokens


def is_magic_words(val: str) -> bool:
    s = val.strip()
    if not s:
        return False
    # 檢查 @An Tym@ 或純咒語詞組
    stripped = s.strip("@~* ")
    if not stripped:
        return True
    words = re.findall(r"[A-Za-z]+", stripped)
    if not words:
        return False
    if all(w.lower() in RUNIC_WORDS for w in words) and ("@" in s or len(words) <= 5):
        return True
    return False


def is_non_translatable_string(val: str, role: str, prev_tok, next_tok) -> bool:
    if not val or not val.strip():
        return True
    # 必須至少包含英文字母
    if not re.search(r"[A-Za-z]", val):
        return True

    stripped = val.strip()
    # 檔案路徑、副檔名、資源前綴
    if re.search(r"\.(lua|png|wav|ogg|mp3|ttf|json|ghost|dat|flx|vga)$", stripped, re.I):
        return True
    if stripped.startswith(("U7FACES", "Data/", "Images/", "Audio/", "GUI/", "func_", "npc_", "utility_", "spell_", "object_")):
        return True
    # 除錯字串
    if re.match(r"^(LUA:|func_[0-9A-Fa-f]+:|eventid\s*==)", stripped):
        return True
    # 僅英文冠詞
    if val in ("a ", "an ", "the ", "A ", "An ", "The ", "a", "an", "the"):
        return True
    # 僅逗號/空白分隔符之類
    if val.strip(" ,.;:!?\"'@~*^-_/\\") == "":
        return True
    # Lua type() 比對
    if stripped in LUA_TYPE_NAMES and ((prev_tok and prev_tok.text in ("==", "~=")) or (next_tok and next_tok.text in ("==", "~="))):
        return True
    # 魔法咒語保留英文
    if is_magic_words(val):
        return True
    # 純佔位或變數格式字串如 "%s" / "%d"
    if re.fullmatch(r"(%[0-9.\-+]*[sdifxX]|\\n|\\r|\s)+", stripped):
        return True
    # snake_case 內部識別碼或狀態名稱（如 "find_plate", "walk_to_table"）
    if re.fullmatch(r"[a-z][a-z0-9]*(?:_[a-z0-9]+)+", stripped):
        return True
    return False


def analyze_lua_strings(src: str, filename: str):
    """回傳要翻譯的條目清單與原始 token 清單"""
    tokens = tokenize_lua(src)
    n = len(tokens)

    # 追蹤函式呼叫堆疊，識別每個括號與大括號所在的呼叫背景
    # 簡化並精準解析括號層級：記錄每個 '(' 的呼叫函式名稱與逗號索引，以及 '{' 所在的元件索引
    paren_stack = []  # elements: {"func": str|None, "arg_idx": int, "in_table": bool, "table_idx": int}
    string_roles = {}  # tok_index -> "keyword" | "dialogue" | "ignore"

    # 先找出曾經傳給 add_answer / remove_answer / ask_answer / utility_select_option_index_1036 的變數名
    answer_list_vars = set()
    for idx, t in enumerate(tokens):
        if t.kind == "IDENT" and t.text in (
            "add_answer", "remove_answer", "ask_answer", "utility_select_option_index_1036"
        ):
            if idx + 2 < n and tokens[idx + 1].text == "(" and tokens[idx + 2].kind == "IDENT":
                if idx + 3 < n and tokens[idx + 3].text in (",", ")"):
                    answer_list_vars.add(tokens[idx + 2].text)

    # 掃描 token 以判定呼叫上下文
    current_assigned_var = None
    for idx, t in enumerate(tokens):
        if t.kind == "OP":
            if t.text == "(":
                caller = None
                if idx > 0 and tokens[idx - 1].kind == "IDENT":
                    caller = tokens[idx - 1].text
                paren_stack.append({"kind": "paren", "func": caller, "idx": 0})
            elif t.text == "{":
                parent_func = None
                parent_arg = 0
                for frame in reversed(paren_stack):
                    if frame["kind"] == "paren":
                        parent_func = frame["func"]
                        parent_arg = frame["idx"]
                        break
                # 檢查是否賦值給 answer_list_vars
                assigned_ans = False
                if idx >= 2 and tokens[idx - 1].text == "=" and tokens[idx - 2].kind == "IDENT":
                    if tokens[idx - 2].text in answer_list_vars:
                        assigned_ans = True
                paren_stack.append({
                    "kind": "table",
                    "func": parent_func,
                    "parent_arg": parent_arg,
                    "idx": 0,
                    "assigned_ans": assigned_ans,
                })
            elif t.text == ",":
                if paren_stack:
                    paren_stack[-1]["idx"] += 1
            elif t.text == ")":
                while paren_stack:
                    top = paren_stack.pop()
                    if top["kind"] == "paren":
                        break
            elif t.text == "}":
                while paren_stack:
                    top = paren_stack.pop()
                    if top["kind"] == "table":
                        break
            continue

        if t.kind != "STRING":
            continue

        prev_tok = tokens[idx - 1] if idx > 0 else None
        next_tok = tokens[idx + 1] if idx + 1 < n else None

        # 檢查所在呼叫上下文
        role = None
        top_func = None
        in_table = False
        table_elem_idx = 0
        assigned_ans = False

        for frame in reversed(paren_stack):
            if frame["kind"] == "table" and not in_table:
                in_table = True
                table_elem_idx = frame["idx"]
                assigned_ans = frame["assigned_ans"]
                if frame["func"]:
                    top_func = frame["func"]
                break
            elif frame["kind"] == "paren":
                top_func = frame["func"]
                break

        if top_func in IGNORE_CALL_FUNCS:
            role = "ignore"
        elif top_func == "get_flag" or top_func == "set_flag":
            role = "ignore"
        elif top_func in KEYWORD_FUNCS or assigned_ans or top_func == "utility_select_option_index_1036":
            role = "keyword"
        elif top_func in MIXED_PROMPT_LIST_FUNCS:
            if in_table and table_elem_idx == 0:
                role = "dialogue"
            else:
                role = "keyword"
        elif top_func in DIALOG_FUNCS:
            if top_func == "execute_usecode_array":
                # 僅提取 @...@ 包圍的氣泡台詞（忽略其他動畫/動作參數）
                if t.value.startswith("@") and t.value.endswith("@"):
                    role = "dialogue"
                else:
                    role = "ignore"
            else:
                role = "dialogue"
        elif (prev_tok and prev_tok.text in ("==", "~=")) or (next_tok and next_tok.text in ("==", "~=")):
            # 若出現在 state == "..." 狀態機比對則略過，其餘視為對話關鍵字比對
            if idx >= 2 and tokens[idx - 2].text == "state":
                role = "ignore"
            else:
                role = "keyword"
        elif (prev_tok and prev_tok.text == "..") or (next_tok and next_tok.text == ".."):
            role = "dialogue"
        elif prev_tok and prev_tok.text in ("and", "or", "return"):
            if idx >= 2 and tokens[idx - 2].text == "state":
                role = "ignore"
            else:
                role = "dialogue"
        elif in_table:
            # 檢查是否在 table 中且看起來像句子或物品
            role = "dialogue"
        elif prev_tok and prev_tok.text == "=":
            if idx >= 2 and tokens[idx - 2].text == "state":
                role = "ignore"
            else:
                role = "dialogue"
        else:
            role = "ignore"

        if role != "ignore" and is_non_translatable_string(t.value, role, prev_tok, next_tok):
            role = "ignore"

        string_roles[idx] = role

    # 若一個檔案完全沒有任何對話／關鍵字／書本字串，則略過
    has_meaningful = any(r in ("keyword", "dialogue") for r in string_roles.values())
    if not has_meaningful:
        return None

    # 彙整成待翻譯條目（同一 keyword 原文共用同一 id，確保三位一體一致性！）
    items = []
    keyword_map = {}  # en_text -> item_dict
    item_seq = 0

    for idx, t in enumerate(tokens):
        role = string_roles.get(idx, "ignore")
        if role == "ignore":
            continue

        val = t.value
        occ = {"start": t.start, "end": t.end}

        if role == "keyword":
            if val in keyword_map:
                keyword_map[val]["occurrences"].append(occ)
            else:
                item_seq += 1
                fixed_zh = FIXED_KEYWORDS.get(val)
                item = {
                    "id": f"k{item_seq}",
                    "role": "keyword",
                    "en": val,
                    "occurrences": [occ],
                }
                if fixed_zh is not None:
                    item["fixed_zh"] = fixed_zh
                keyword_map[val] = item
                items.append(item)
        else:
            item_seq += 1
            item = {
                "id": f"d{item_seq}",
                "role": "dialogue",
                "en": val,
                "occurrences": [occ],
            }
            items.append(item)

    # 過濾掉完全只剩下 fixed_zh 或無任何有效條目的情況
    if not items:
        return None

    return {
        "filename": filename,
        "items": items,
    }


def load_previous_translations():
    """從現有的 extracted 與 translated 快取中建立 (filename -> {(role, en): zh}) 映射，保留已完成譯文。"""
    cache = {}
    if not EXTRACTED_DIR.exists() or not TRANSLATED_DIR.exists():
        return cache
    for tr_path in TRANSLATED_DIR.glob("*.json"):
        fn = tr_path.name[:-5]
        ext_path = EXTRACTED_DIR / f"{fn}.json"
        if not ext_path.exists():
            continue
        try:
            ext_data = json.loads(ext_path.read_text(encoding="utf-8"))
            tr_data = json.loads(tr_path.read_text(encoding="utf-8"))
        except Exception:
            continue
        zh_by_id = {
            it["id"]: it["zh"]
            for it in tr_data.get("items", [])
            if isinstance(it.get("zh"), str) and it["zh"].strip()
        }
        fmap = {}
        for it in ext_data.get("items", []):
            zh = it.get("fixed_zh") or zh_by_id.get(it["id"])
            if zh:
                fmap[(it["role"], it["en"])] = zh
        if fmap:
            cache[fn] = fmap
    return cache


def cmd_extract():
    EXTRACTED_DIR.mkdir(parents=True, exist_ok=True)
    TRANSLATED_DIR.mkdir(parents=True, exist_ok=True)
    SCRIPTS_ZH_DIR.mkdir(parents=True, exist_ok=True)

    # 先讀取既有譯文快取以支援增量補翻
    prev_cache = load_previous_translations()

    # 清空舊的 extracted 與過時檔案的 translated/zh（對已移除於 SKIP_FILES 的檔則不清手寫檔）
    for old_f in EXTRACTED_DIR.glob("*.json"):
        old_f.unlink()

    all_files = sorted(SCRIPTS_SRC_DIR.glob("*.lua"))
    extracted_metas = []
    total_items = 0
    total_pending_items = 0
    total_fixed_items = 0
    reused_files = 0
    reused_items = 0

    for path in all_files:
        bn = path.name
        if bn in SKIP_FILES or bn.startswith("spell_"):
            continue
        src = path.read_text(encoding="utf-8", errors="replace")
        # 確保目標腳本真的有對話／氣泡／書本／台詞呼叫
        no_cmt = re.sub(r"--[^\n]*", "", src)
        if not re.search(
            r"\b(add_dialogue|add_verses|second_speaker|ask_yes_no|ask_number|ask_answer|ask_multiple_choice|add_answer|remove_answer|get_purchase_option|cmps|bark|bark_npc|bark_bake|bark_random|display_message|open_book|say|say_with_newline|item_say|npc_bark|utility_apply_value_action_1022|utility_apply_value_action_alt_1023|utility_check_status_add_container_1075)\s*\(",
            no_cmt,
        ):
            continue

        result = analyze_lua_strings(src, bn)
        if not result:
            continue

        out_path = EXTRACTED_DIR / f"{bn}.json"
        out_path.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding="utf-8")

        f_prev = prev_cache.get(bn, {})
        preserved_items = []
        tr_missing_items = []

        for it in result["items"]:
            if "fixed_zh" in it:
                continue
            prev_zh = f_prev.get((it["role"], it["en"]))
            if prev_zh:
                preserved_items.append({"id": it["id"], "zh": prev_zh})
                reused_items += 1
            else:
                tr_missing_items.append(it)

        total_items += len(result["items"])
        total_pending_items += len(tr_missing_items)
        total_fixed_items += sum(1 for it in result["items"] if "fixed_zh" in it)

        # 若無任何缺漏條目（全數命中 fixed_zh 或已繼承舊譯文），直接寫出 translated 並 apply
        if not tr_missing_items:
            tr_data = {
                "filename": bn,
                "items": preserved_items if preserved_items else [
                    {"id": it["id"], "zh": it["fixed_zh"]} for it in result["items"]
                ],
            }
            (TRANSLATED_DIR / f"{bn}.json").write_text(
                json.dumps(tr_data, ensure_ascii=False, indent=2), encoding="utf-8"
            )
            apply_single(bn)
            reused_files += 1
        else:
            # 保留部分已譯條目，方便 workflow 僅補翻缺漏的 ID
            if preserved_items:
                tr_partial = {"filename": bn, "items": preserved_items}
                (TRANSLATED_DIR / f"{bn}.json").write_text(
                    json.dumps(tr_partial, ensure_ascii=False, indent=2), encoding="utf-8"
                )
            elif (TRANSLATED_DIR / f"{bn}.json").exists():
                (TRANSLATED_DIR / f"{bn}.json").unlink()

            missing_chars = sum(len(it["en"]) for it in tr_missing_items)
            extracted_metas.append({
                "filename": bn,
                "pending_count": len(tr_missing_items),
                "pending_chars": missing_chars,
            })

    # 依 pending_chars 均衡分批（每批目標上限 ~16,000 字元且最多 12 個檔案）
    batches = []
    cur_batch = []
    cur_chars = 0
    MAX_CHARS = 16000
    MAX_FILES = 12

    # 大檔案優先排在前面獨立成批，中小檔案合併成均衡批
    for meta in sorted(extracted_metas, key=lambda x: -x["pending_chars"]):
        if cur_batch and (cur_chars + meta["pending_chars"] > MAX_CHARS or len(cur_batch) >= MAX_FILES):
            batches.append({
                "batch_id": len(batches) + 1,
                "files": [m["filename"] for m in cur_batch],
                "chars": cur_chars,
            })
            cur_batch = []
            cur_chars = 0
        cur_batch.append(meta)
        cur_chars += meta["pending_chars"]

    if cur_batch:
        batches.append({
            "batch_id": len(batches) + 1,
            "files": [m["filename"] for m in cur_batch],
            "chars": cur_chars,
        })

    BATCHES_FILE.write_text(json.dumps(batches, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Extracted incremental: {len(extracted_metas)} files need translation, {reused_files} files reused/fixed")
    print(f"Items: total={total_items}, fixed={total_fixed_items}, reused={reused_items}, new_pending={total_pending_items}")
    print(f"Total batches: {len(batches)}, new_pending chars: {sum(b['chars'] for b in batches)}")


def apply_single(filename: str) -> bool:
    ext_path = EXTRACTED_DIR / f"{filename}.json"
    tr_path = TRANSLATED_DIR / f"{filename}.json"
    src_path = SCRIPTS_SRC_DIR / filename
    out_path = SCRIPTS_ZH_DIR / filename

    if not ext_path.exists() or not tr_path.exists() or not src_path.exists():
        print(f"ERROR: Missing file for apply {filename}", file=sys.stderr)
        return False

    ext_data = json.loads(ext_path.read_text(encoding="utf-8"))
    tr_data = json.loads(tr_path.read_text(encoding="utf-8"))
    src = src_path.read_text(encoding="utf-8", errors="replace")

    zh_by_id = {}
    for it in tr_data.get("items", []):
        zh_by_id[it["id"]] = it["zh"]

    replacements = []  # (start, end, replacement_literal)
    for item in ext_data["items"]:
        zh = item.get("fixed_zh")
        if zh is None:
            zh = zh_by_id.get(item["id"])
        if zh is None:
            print(f"ERROR: Missing translation id {item['id']} in {filename}", file=sys.stderr)
            return False
        lit = escape_lua_double_quoted(zh)
        for occ in item["occurrences"]:
            replacements.append((occ["start"], occ["end"], lit))

    # 檢查無重疊偏移後，由後往前精準替換
    replacements.sort(key=lambda x: x[0], reverse=True)
    last_start = len(src) + 1
    buf = src
    for start, end, lit in replacements:
        if end > last_start:
            print(f"ERROR: Overlapping replacement in {filename} at {start}-{end}", file=sys.stderr)
            return False
        buf = buf[:start] + lit + buf[end:]
        last_start = start

    # 將搭配 .. 變數拼接的前導孤立 "@^" 或 "@" 轉為中文左引號 "「"
    buf = re.sub(r'"@\^"\s*\.\.', '"「" ..', buf)
    buf = re.sub(r'"@"\s*\.\.', '"「" ..', buf)

    SCRIPTS_ZH_DIR.mkdir(parents=True, exist_ok=True)
    out_path.write_text(buf, encoding="utf-8", newline="\n")
    return True


def cmd_apply(target: str):
    if target == "--all":
        count = 0
        ok = True
        for tr_path in sorted(TRANSLATED_DIR.glob("*.json")):
            fn = tr_path.name[:-5]  # strip .json
            if apply_single(fn):
                count += 1
            else:
                ok = False
        print(f"Applied {count} scripts.")
        if not ok:
            sys.exit(1)
    else:
        if not apply_single(target):
            sys.exit(1)


def main():
    parser = argparse.ArgumentParser()
    sub = parser.add_subparsers(dest="cmd", required=True)
    sub.add_parser("extract")
    p_app = sub.add_parser("apply")
    p_app.add_argument("target", help="filename.lua or --all")
    args = parser.parse_args()
    if args.cmd == "extract":
        cmd_extract()
    elif args.cmd == "apply":
        cmd_apply(args.target)


if __name__ == "__main__":
    main()
