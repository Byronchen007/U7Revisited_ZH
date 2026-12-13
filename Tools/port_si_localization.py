#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
將 D:/github_games/Ultima7-SI-zh-TW 的繁體中文翻譯資源與規範，
移植轉換為 U7Revisited (Ultima VII: The Black Gate) 使用的 UTF-8 本地化資料檔。
"""

import json
import os
import re
from pathlib import Path

SI_ROOT = Path(r"D:\github_games\Ultima7-SI-zh-TW")
U7R_ROOT = Path(r"D:\github_games\U7Revisited")
OUT_DIR = U7R_ROOT / "Redist" / "Data" / "Localization" / "zh-TW"

# 針對 Black Gate 專有或 SI 字典未覆蓋之基礎物件／地名／雜項的補齊譯名
BG_EXTRA_SHAPES = {
    "arrow": "箭矢",
    "fireball": "火球",
    "ether": "乙太",
    "ford": "淺灘",
    "rut": "車轍",
    "enchant missiles": "魔法飛彈",
    "heal": "醫療術",
    "destroy trap": "摧毀陷阱",
    "sleep": "催眠術",
    "unlock magic": "開鎖術",
    "dispel field": "解除力場",
    "seance": "招魂術",
    "explosion": "爆炸術",
    "reveal": "現形術",
    "charm": "魅惑術",
    "flamestrike": "烈焰打擊",
    "gangplank": "跳板",
    "oppressor": "壓迫者",
    "The Ferryman": "擺渡人",
    "stand": "架台",
    "pocketwatch": "懷錶",
    "greer plant": "格里爾植物",
    "beam of light": "光束",
    "alchemist device": "煉金裝置",
    "Caddelite meteor": "卡德萊特隕石",
    "Knight's Bridge piece": "騎士橋棋子",
    "blue flag": "藍旗",
    "Abbey door": "修道院大門",
    "flying Gargoyle": "飛行石像鬼",
    "Alagner": "Alagner",
    "Papa": "Papa",
    "Mama": "Mama",
    "ethereal monster": "乙太怪物",
    "blinker": "瞬移怪",
    "red flag": "紅旗",
    "Sphere Generator": "球形生成器",
    "Cube Generator": "立方生成器",
    "Tetrahedron Generator": "四面體生成器",
    "green flag": "綠旗",
    "top": "頂部",
    "delta": "三角洲",
    "Go away!": "走開！",
    "iron bars": "鐵柵欄",
    "mysterious craft": "神秘飛行器",
    "Gargoyle warrior": "石像鬼戰士",
    "musket": "火槍",
    "banner": "旗幟",
    "The Passion Play Theatre": "受難劇院",
    "closed shutters": "關閉的百葉窗",
    "wedding ring": "結婚戒指",
    "ring of invisibility": "隱形戒指",
    "ring of protection": "保護戒指",
    "ring of regeneration": "再生戒指",
    "cooking utensils": "烹飪用具",
    "cart": "手推車",
    "metal wall": "金屬牆",
    "blacksmith": "鐵匠",
    "The Black Gate": "黑月之門",
    "laboratory burner": "實驗室燃燒器",
    "gargoyle futon": "石像鬼蒲團",
    "sage": "賢者",
    "open shutters": "開啟的百葉窗",
    "tropical plant": "熱帶植物",
    "kite": "風箏",
    "Virtue Stone": "美德之石",
    "greaves": "護脛",
    "liche": "巫妖",
    "three headed hydra": "三頭九頭蛇",
    "Kissme": "Kissme",
    "eating utensils": "餐具",
    "ferry": "渡船",
    "honeycomb": "蜂巢",
    "mining machine": "採礦機",
    "conveyer belt": "輸送帶",
    "The Black Gate Dais": "黑月之門祭壇",
    "giant bones": "巨大骨骸",
    "crops": "農作物",
    "wagon floor": "馬車底板",
    "wagon wheel": "馬車輪",
    "hood": "兜帽",
    "wounded man": "受傷的男子",
    "beggar": "乞丐",
    "entertainer": "藝人",
    "Gargoyle noble": "石像鬼貴族",
    "sling": "投石索",
    "Gargoyle worker": "石像鬼工人",
    "Smith the Horse": "駿馬 Smith",
    "Frank the Fox": "狐狸 Frank",
    "Sherry the Mouse": "老鼠 Sherry",
    "emp": "森靈",
    "Draxinusom": "Draxinusom",
    "highwayman": "強盜",
    "Spark": "Spark",
    "Jaana": "Jaana",
    "bee": "蜜蜂",
    "puppet show": "木偶戲台",
    "drake": "幼龍",
    "Hook": "Hook",
    "stained glass window": "彩繪玻璃窗",
    "gremlin": "小魔怪",
    "closed drawbridge": "升起的吊橋",
    "glass counter tops": "玻璃櫃檯",
    "Virtue Roulette Table": "美德輪盤桌",
    "mouse": "老鼠",
    "sea serpent": "海蛇",
    "wisp": "幽光精靈",
    "spent sconce": "熄滅的壁燈",
    "broken columns": "斷裂石柱",
    "Hoe of Destruction": "毀滅之鋤",
    "magic boomerang": "魔法迴力鏢",
    "hawk": "鷹",
    "Magebane": "法師剋星",
    "/love arrow//s": "愛之箭",
    "great dagger": "大匕首",
    "The Death Scythe": "死神鐮刀",
    "/starburst//s": "星爆箭",
    "/Tseramed Arrow//s": "Tseramed 之箭",
    "leather gloves": "皮手套",
    "ammunition": "彈藥",
    "leather collar": "皮項圈",
    "shoes": "鞋子",
    "gorget": "護喉",
    "main gauche": "左手短劍",
    "/kni/fe/ves": "小刀",
    "The Time Lord": "時間領主",
    "fern": "蕨類植物",
    "custom sword": "訂製長劍",
    "/serpentine dagger//s": "蛇紋匕首",
    "serpentine sword": "蛇紋劍",
    "Caddellite Helmet": "卡德萊特頭盔",
    "triple crossbow": "三連發十字弓",
    "venom": "毒液",
    "topiary": "修剪灌木",
    "sword blank": "劍坯",
    "sack of wheat": "一袋小麥",
    "mechanism": "機械裝置",
    "blank type": "空白類型",
    "lyre": "七弦琴",
    "cannon": "加農砲",
    "cannon ball": "砲彈",
    "powder keg": "火藥桶",
    "rope ladder": "繩梯",
    "guillotine": "斷頭台",
    "log saw": "鋸木機",
    "mill stone": "磨石",
    "tombstone": "墓碑",
    "Fellowship Icon": "友誼會徽章",
    "Virtue Roulette Wheel": "美德輪盤",
    "lens": "透鏡",
    "horse": "馬",
    "Caddellite chunks": "卡德萊特礦塊",
    "baby": "嬰兒",
    "pants": "長褲",
    "stuffed toy": "絨毛玩偶",
    "strength tester": "測力機",
    "telescope": "望遠鏡",
    "The Orrery Crystal": "太陽系儀水晶",
    "Soul Cage": "靈魂牢籠",
    "Well of Souls": "靈魂之井",
    "alchemist aparatus": "煉金儀器",
    "stone harpie": "石像鷹身女妖",
    "vial": "藥瓶",
    "orrery paths": "星軌",
    "ethereal ring": "乙太戒指",
    "The Rat Race Game": "賽鼠遊戲",
    "The Planet Britannia": "不列顛尼亞行星模型",
    "The Moon Trammel": "Trammel 月球模型",
    "small orrery": "小型太陽系儀",
    "/smokebomb//s": "煙霧彈",
    "orrery viewer": "太陽系儀觀測鏡",
    "honey": "蜂蜜",
    "flaming oil": "燃燒油瓶",
    "Orb of the Moons": "月之寶珠",
    "The Vortex Cube": "漩渦魔方",
    "sword in a stone": "石中劍",
    "invisibility dust": "隱形粉塵",
    "Magician's Wand": "魔術師魔杖",
    "draft horse": "挽馬",
    "sealed box": "密封箱",
    "unsealed box": "未密封箱",
    "Forskis": "Forskis",
    "The Triples Game": "三子遊戲",
    "The Rack": "刑架",
    "stone chips": "碎石",
    "tree top": "樹冠",
    "/bandage//s": "繃帶",
    "gear": "齒輪",
    "Avatar Costume": "聖者戲服",
    "flying carpet": "飛毯",
    "magic gorget": "魔法護喉",
    "greenhouse roof": "溫室屋頂",
    "Rats Face Cage": "鼠面籠",
    "shaft": "礦井豎井",
    "kitchen items": "廚房用具",
    "toddler": "幼童",
    "victim": "受害者",
    "Rune": "符文",
    "Elizabeth": "Elizabeth",
    "Abraham": "Abraham",
    "Fellowship member": "友誼會成員",
    "Fellowship Staff": "友誼會手杖",
    "anchor": "船錨",
    "test tubes": "試管",
    "horn": "號角",
    "pool of water": "水池",
    "blackrock": "黑石",
    "chunks of lead": "鉛塊",
    "chunks of iron ore": "鐵礦石塊",
    "betting marker": "下注標記",
    "millsaw": "水車鋸",
    "water wheel": "水車",
    "portcullis door": "吊閘門",
    "Gargoyle jewelry": "石像鬼珠寶",
    "Guardian Statue": "守護者雕像",
    "/bee stinger//s": "蜂刺",
    "barkeep": "酒保",
    "The Moon Felucca": "Felucca 月球模型",
    "Enclosed Prism": "封閉棱鏡",
    "wagon door": "馬車門",
    "wagon": "馬車",
    "wagon roof": "馬車頂",
    "Prism": "棱鏡",
    "The Dark Core": "黑暗核心",
    "cradle": "搖籃",
    "horseshoe": "馬蹄鐵",
    "prism": "棱鏡",
    "rocking horse": "木馬",
    "Golem": "魔像",
    "time barrier": "時間屏障",
    "haystack": "乾草堆",
}

BG_EXTRA_MISC = {
    256: "黑珍珠",
    257: "血苔",
    258: "龍葵",
    259: "曼陀羅根",
    260: "大蒜",
    261: "人蔘",
    262: "蜘蛛絲",
    263: "硫磺灰",
    264: "安卡護符",
    265: "友誼會徽章",
    266: "吊飾盒",
    267: "麵包",
    268: "麵包",
    269: "小圓麵包",
    270: "水果蛋糕",
    271: "蛋糕",
    272: "餡餅",
    273: "糕點",
    274: "香腸",
    275: "羊肉",
    276: "牛肉",
    277: "禽肉",
    278: "火腿",
    279: "鱒魚",
    280: "比目魚",
    281: "肉塊",
    282: "肉乾",
    283: "蘋果",
    284: "香蕉",
    285: "胡蘿蔔",
    286: "葡萄",
    287: "南瓜",
    288: "南瓜",
    289: "韭蔥",
    290: "排骨",
    291: "雞蛋",
    292: "奶油",
    293: "起司",
    294: "起司",
    295: "綠起司",
    296: "馬鈴薯",
    297: "炸魚薯條",
    298: "銀葉草餐",
    299: "黃金六分儀",
    300: "六分儀",
    301: "法槌",
    302: "羽毛筆",
    303: "墨水瓶",
    304: "羽毛筆座",
    305: "書籤",
    306: "拆信刀",
    307: "文件",
    308: "封蠟",
    309: "印章",
    310: "吸墨器",
    311: "鸚鵡",
    312: "算盤",
    313: "封蠟",
    314: "文件",
    315: "羽毛筆",
    316: "羽毛筆",
    317: "鏡子",
    318: "響板",
    319: "響板",
    320: "響板",
    321: "鈴鐺",
    322: "你自己",
    323: "轟！",
    324: "「我有種不好的預感…」",
    325: "階級",
    326: "第一",
    327: "第二",
    328: "第三",
    329: "第四",
}

BG_SPELLS_ZH = {
    0: ("喚醒術", "喚醒沉睡中的生物。"),
    1: ("氣候術", "引發或停止暴風雨。"),
    2: ("熄滅術", "熄滅指定的光源。"),
    3: ("煙火術", "在施法者周圍製造繽紛的光爆。"),
    4: ("微光術", "製造微弱的照明光亮。"),
    5: ("求救術", "向不列顛王尋求緊急救援。"),
    6: ("點燃術", "點燃指定的火把或光源。"),
    7: ("雷鳴術", "發出震耳欲聾的雷鳴聲響。"),
    8: ("製造食物", "憑空變出可食用的食物。"),
    9: ("解毒術", "解除目標身上的毒素。"),
    10: ("偵測陷阱", "揭露附近隱藏的機關陷阱。"),
    11: ("大熄滅術", "熄滅大範圍內的所有光源。"),
    12: ("大點燃術", "點燃大範圍內的所有光源。"),
    13: ("亮光術", "照亮施法者周圍的黑暗區域。"),
    14: ("定位術", "顯示施法者當前所在的世界座標。"),
    15: ("群體喚醒術", "喚醒所有沉睡的夥伴。"),
    16: ("摧毀陷阱", "解除並摧毀指定的陷阱。"),
    17: ("附魔術", "為投射武器賦予魔法力量。"),
    18: ("火焰爆裂", "對敵人發射灼熱的火焰衝擊。"),
    19: ("大亮光術", "在長時間內照亮廣大區域。"),
    20: ("大解毒術", "解除所有隊友身上的毒素。"),
    21: ("保護術", "暫時提升目標的防禦護甲。"),
    22: ("遙控術", "隔空操作遠處的物品與開關。"),
    23: ("巫師之眼", "以漂浮的魔法視角偵察周圍環境。"),
    24: ("詛咒術", "削弱敵人的戰鬥能力。"),
    25: ("醫療術", "恢復目標的生命值。"),
    26: ("蜂群術", "召喚大批飛蟲攻擊敵人。"),
    27: ("保護眾人", "為全體隊伍成員提供護甲保護。"),
    28: ("麻痺術", "使敵人暫時無法動彈。"),
    29: ("窺視術", "顯現目前所在區域的全景地圖。"),
    30: ("毒擊術", "使目標陷入中毒狀態。"),
    31: ("催眠術", "使敵人陷入沉睡。"),
    32: ("召遣術", "召喚生物前來協助戰鬥。"),
    33: ("霹靂閃電", "對敵人施放強力的閃電攻擊。"),
    34: ("標記術", "將傳送座標刻印在美德之石上。"),
    35: ("大詛咒術", "同時削弱視野內的所有敵人。"),
    36: ("召回術", "傳送至已標記的美德之石位置。"),
    37: ("現形術", "揭露隱藏或隱形的生物與物件。"),
    38: ("降靈術", "與已逝者的靈魂交談。"),
    39: ("開鎖術", "以魔法開啟上鎖的門扉與寶箱。"),
    40: ("魅惑術", "暫時控制敵人的心智為我方作戰。"),
    41: ("狂舞術", "迫使周圍所有人不由自主地跳舞。"),
    42: ("解除力場", "驅散魔法能量與元素力場。"),
    43: ("爆炸術", "在指定區域引發劇烈爆炸。"),
    44: ("大醫療術", "大幅恢復目標的生命值。"),
    45: ("隱身術", "使目標在敵人視線中隱形。"),
    46: ("火焰力場", "在地面製造一道阻擋與灼燒敵人的火牆。"),
    47: ("大催眠術", "使周圍所有敵人陷入沉睡。"),
    48: ("造成恐懼", "使敵人陷入恐懼並四處逃竄。"),
    49: ("複製術", "製造一個生物的複製體。"),
    50: ("火焰環", "在施法者周圍形成一圈護衛火環。"),
    51: ("烈焰打擊", "對目標降下毀滅性的烈焰柱。"),
    52: ("魔法風暴", "召喚席捲戰場的魔法毀滅風暴。"),
    53: ("毒霧力場", "在地面製造一道劇毒屏障。"),
    54: ("睡眠力場", "在地面製造一道使踏入者沉睡的力場。"),
    55: ("震動術", "引發劇烈地震擊倒敵人。"),
    56: ("點金術", "將物品轉化為金幣。"),
    57: ("死亡箭", "發射致命的黑暗能量箭。"),
    58: ("延遲爆炸術", "埋設於短暫延遲後引爆的魔法陷阱。"),
    59: ("能量力場", "製造一道無法穿越的純能量屏障。"),
    60: ("能量之霧", "在區域內釋放致命的能量毒霧。"),
    61: ("群體魅惑", "控制大量敵人的心智。"),
    62: ("大力術", "大幅提升全體隊伍的戰鬥力量。"),
    63: ("回復術", "完全恢復全體隊伍的生命與狀態。"),
    64: ("末日審判", "毀滅世界上幾乎所有的生物。"),
    65: ("死亡漩渦", "釋放自主追蹤敵人的致命能量漩渦。"),
    66: ("大死亡術", "瞬間奪走視野內所有敵人的生命。"),
    67: ("全體隱形", "使所有隊伍成員同時隱形。"),
    68: ("復活術", "使陣亡的夥伴重返生命。"),
    69: ("召喚術", "召喚強大的異界魔物助戰。"),
    70: ("劍擊術", "召喚無形的魔法利劍斬擊敵人。"),
    71: ("時光暫停", "短暫凍結整個世界的時間流動。"),
}

CIRCLE_NAMES_ZH = {
    0: "線性法術",
    1: "第一環",
    2: "第二環",
    3: "第三環",
    4: "第四環",
    5: "第五環",
    6: "第六環",
    7: "第七環",
    8: "第八環",
}

REAGENTS_ZH = {
    "Black Pearl": "黑珍珠",
    "Blood Moss": "血苔",
    "Nightshade": "龍葵",
    "Mandrake Root": "曼陀羅根",
    "Garlic": "大蒜",
    "Ginseng": "人蔘",
    "Spider Silk": "蜘蛛絲",
    "Sulfurous Ash": "硫磺灰",
}

UI_TRANSLATIONS = {
    # 主選單與角色建立
    "Start New Game": "開始新遊戲",
    "Load Game": "讀取進度",
    "Sandbox Mode": "沙盒模式",
    "Watch The Patreon Parade!": "觀看贊助者遊行！",
    "Credits": "製作人員",
    "Options": "選項",
    "Quit": "離開",
    "New Game": "新遊戲",
    "Name": "姓名",
    "Avatar": "聖者",
    "Male": "男性",
    "Female": "女性",
    "Start": "開始",
    "Back": "返回",
    "Save": "儲存",
    "Load": "讀取",
    "Cancel": "取消",
    " Cancel ": " 取消 ",
    "OK": "確定",
    "  OK  ": "  確定  ",
    "Yes": "是",
    "No": "否",
    "Exit": "離開",
    "Close": "關閉",
    "Delete": "刪除",

    # Translation_Guide.md 常用 UI 選項與稱謂 (嚴格遵守)
    "name": "姓名",
    "job": "職業",
    "bye": "告辭",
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
    "yes": "是",
    "no": "否",
    "milord": "大人",
    "milady": "女士",
    "Milord": "大人",
    "Milady": "女士",

    # 狀態視窗、法術書與 Ghost UI
    "Circle": "環階",
    "First": "第一",
    "Second": "第二",
    "Third": "第三",
    "Fourth": "第四",
    "Fifth": "第五",
    "Sixth": "第六",
    "Seventh": "第七",
    "Eighth": "第八",
    "Linear": "線性",
    "Level": "等級",
    "Level:": "等級：",
    "Strength:": "力量：",
    "Dexterity:": "敏捷：",
    "Intelligence:": "智力：",
    "Combat:": "戰鬥：",
    "Magic:": "魔法：",
    "Training:": "訓練：",
    "Experience:": "經驗：",
    "Current HP:": "目前生命：",
    "Max HP:": "最大生命：",
    "Current MP:": "目前魔力：",
    "Max MP:": "最大魔力：",
    "Endurance:": "耐力：",
    "Charisma:": "魅力：",
    "Team:": "陣營：",
    "GOLD: 0": "金幣: 0",
    "WEIGHT: 0/0": "負重: 0/0",
    "NPC List": "NPC 清單",
    "Search NPC Name:": "搜尋 NPC 名稱：",
    "Sort Act": "依行動排序",
    "Sort ID": "依 ID 排序",
    "Sort Name": "依名稱排序",
    "New Script Name:": "新腳本名稱：",
    "Old Script Name:": "舊腳本名稱：",
    "Clear": "晴朗",
    "Cloudy": "多雲",
    "Fog": "起霧",
    "Overcast": "陰天",
    "Rain": "下雨",
    "Snow": "下雪",
    "Sparkle": "星塵",
    "< Dir": "< 風向",
    "Dir >": "風向 >",
    "Medium": "中等",
    "Wind Off": "無風",
    "Other Patrons:": "其他贊助者：",
    "Press ESC to exit.": "按 ESC 離開。",
    "Press ESC to return to the main menu.": "按 ESC 返回主選單。",
    "Locked": "已上鎖",
    "Unknown": "未知",
    "unknown": "未知",

    # Options 選項介面
    "System": "系統",
    "Gameplay": "遊戲玩法",
    "Music Volume:": "音樂音量：",
    "Sound Volume:": "音效音量：",
    "Resolution:": "解析度：",
    "Fullscreen:": "全螢幕：",
    "Please restart to change resolution.": "請重新啟動以套用解析度變更。",
    "Save/Load": "儲存／讀取",
    "Combat Style:": "戰鬥模式：",
    "Original": "原版即時",
    "Real-Time-Pause": "即時暫停",
    "Turn-Based": "回合制",
    "Auto-start combat on aggro:": "遇敵自動開戰：",

    # LoadSave 存讀檔與系統提示
    "empty": "（空）",
    "Please enter a save name": "請輸入存檔名稱",
    "No save file in this slot": "此欄位沒有存檔",
    "Loading save...": "正在讀取存檔……",
    "Loaded '": "已讀取「",
    "Load failed: ": "讀取失敗：",
    "Game saved as '": "已儲存進度「",
    "Save failed: ": "儲存失敗：",
    "slot ": "欄位 ",

    # Stats 屬性、紙娃娃背包、法術書與物品互動提示
    "GOLD: ": "金幣：",
    "WEIGHT: ": "負重：",
    "Too heavy! Cannot carry that much.": "太重了！搬不動這麼多東西。",
    "Out of range": "超出距離",
    "That will not fit.": "放不進去。",
    "Cannot put lit torch in a container.": "無法將點燃的火把放進容器中。",
    "Can't cast ": "無法施放 ",
    ": Spell script missing": "：缺少法術腳本",
    ": Not enough mana": "：魔力不足",
    ": Missing reagent": "：缺少藥材",
    ": Missing reagent ": "：缺少藥材 ",
    "Can't cast spell: Unknown spell": "無法施法：未知法術",
    ": Spell not learned": "：尚未習得此法術",
    ": No caster": "：沒有施法者",

    # MainState 歡迎提示、操作說明與沙盒狀態
    "Welcome to Ultima VII: Revisited!": "歡迎來到《創世紀 7：重製版》！",
    "Welcome to Ultima VII Revisited!": "歡迎來到《創世紀 7：重製版》！",
    "Press H at any time for help.": "隨時按 H 鍵可開啟操作說明。",
    "Press H for help.": "按 H 鍵開啟操作說明。",
    "Saving and loading are disabled in Sandbox mode.": "沙盒模式下無法儲存與讀取進度。",
    "Camera locked to Avatar.": "鏡頭已鎖定於聖者。",
    "Viewing Ground": "目前視層：地面",
    "Viewing First Floor": "目前視層：一樓",
    "Viewing Second Floor": "目前視層：二樓",
    "Viewing Third Floor": "目前視層：三樓",
    "Placing objects... ": "正在放置物件…… ",
    "Building walk map...": "正在建立行走地圖……",
    "Building roofs...": "正在建立屋頂……",
    "How to play Ultima VII Revisited": "《創世紀 7：重製版》遊玩說明",
    "Back to Game": "返回遊戲",
    "HELP_DEMO_MOVEMENT": "移動方式：\n* 雙擊右鍵：自動移動至該位置。\n* WASD 移動，Q／E 旋轉鏡頭視角。\n* 按住滑鼠右鍵朝游標方向前進。",
    "HELP_DEMO_CHARACTER": "角色畫面：\n* 雙擊聖者開啟角色裝備視窗。\n* 雙擊背包開啟物品欄，可拖放物品至角色或地面。\n* 點擊心形圖示查看角色屬性；點擊磁片圖示開啟存讀檔；\n  點擊打勾圖示關閉視窗。",
    "HELP_DEMO_INTERACTIONS": "互動操作：\n* 將游標停留在物件上可顯示名稱。\n* 拖曳物品並放置於聖者、隊友或背包上即可收入背包。\n* 雙擊世界物件可互動（使用鑰匙類物品會出現綠色目標游標）。\n* 雙擊 NPC 即可展開對話。",
    "Welcome to Ultima VII Revisited Sandbox Mode!": "歡迎來到《創世紀 7：重製版》沙盒模式！",
    "HELP_SANDBOX_INTRO1": "在沙盒模式中，你可以自由拆解與探索遊戲背後的運作機制。",
    "HELP_SANDBOX_INTRO2": "點擊小地圖任意位置即可瞬移前往。\n使用右側除錯選單可切換 NPC 排程、搜尋特定 NPC 與重新命名腳本。",
    "HELP_SANDBOX_KEYS": "F1 - 外觀編輯器   F2 - 放置測試煙火（3 秒後引爆）\nF5 - 將鏡頭鎖定至游標角色（或聖者）   F6 - 像素風格切換\nF7 - 允許自由搬移物件   F8 - 顯示 Lua 腳本除錯文字\nF9 - 顯示物件邊界框   F10 - 顯示尋路資訊   F11 - 標示含腳本物件\nPageUp / PageDown - 切換建築樓層   - / + - 調整時間流逝速度\n數字鍵 Enter - 時間快轉一小時   Ctrl+O - 效能計數   Ctrl+F - 物件搜尋器",

    # LoadingState 載入階段與缺檔提示
    "Loading version...": "正在載入版本資訊……",
    "Loading chunks...": "正在載入地形區塊……",
    "Loading mapfile...": "正在載入地圖檔案……",
    "Loading objects...": "正在載入物件資料……",
    "Loading models...": "正在載入 3D 模型……",
    "Loading shapes...": "正在載入圖形表……",
    "Loading sprites...": "正在載入精靈圖檔……",
    "Loading faces...": "正在載入角色頭像……",
    "Making map...": "正在建構世界地圖……",
    "Loading IFIX...": "正在載入固定物件……",
    "Loading Initial Game State...": "正在載入初始遊戲狀態……",
    "Loading Roofs (flat tiles only)...": "正在載入屋頂資料……",
    "Loading NPC Schedules...": "正在載入 NPC 日程……",
    "Loading spell data...": "正在載入法術資料……",
    "Loading monsters...": "正在載入怪物資料……",
    "Initializing pathfinding system...": "正在初始化尋路系統……",
    "MISSING_U7_DATA_PREFIX": "找不到《創世紀 7》原始資料檔，請將其放置於 ",
    "MISSING_U7_DATA_SUFFIX": " 資料夾中。",

    # TitleState 製作人員、ObjectFinder、npc_edit 與 weather_debug 補遺
    "CREDITS!": "製作人員",
    "ArtMages!": "美術法師",
    "CodeTinkers!": "程式工匠",
    "Special Thanks!": "特別銘謝",
    "Ko-Fi Buyers!": "Ko-Fi 贊助者",
    "Object Finder": "物件搜尋器",
    "Jump": "跳轉",
    "Teleport Party": "傳送隊伍",
    "In world": "位於世界",
    "In container": "位於容器",
    "Enter: jump   Esc: close and clear the results": "Enter：跳轉   Esc：關閉並清除結果",
    "Back in the game, F3 / Shift+F3: next / previous": "回到遊戲後，F3／Shift+F3：下一個／上一個",
    "Map: wheel zooms, right-drag pans, click a dot to jump": "地圖：滾輪縮放、右鍵拖曳平移、點擊紅點跳轉",
    "Can Bleed:": "可流血：",
    "Can Fly:": "可飛行：",
    "Can See Invisible:": "可視隱形：",
    "Can Speak:": "可對話：",
    "Can Swim:": "可游泳：",
    "Has Schedule:": "有行程：",
    "Is Ethereal:": "靈體化：",
    "N  Off": "北  無風",

    # 時間 / 日期與戰鬥模式 HUD 提示
    "Time: ": "時間：",
    "Date: ": "日期：",
    "Real-Time with Pause": "即時暫停",
    " combat is not implemented yet.": " 戰鬥模式尚未實作。",
    "Combat is frozen. Press C or Escape to leave.": "戰鬥已凍結。按 C 或 Esc 鍵離開。",
    " - coming soon. Press C or Escape to leave combat.": " － 即將推出。按 C 或 Esc 鍵離開戰鬥。",
    " - Coming Soon": " － 即將推出",
    "Press C or Escape to leave combat": "按 C 或 Esc 鍵離開戰鬥",
    "Combat restored (": "已恢復戰鬥（",
    "Spell targeting cancelled.": "已取消法術目標選取。",
    "Companion": "夥伴",
    " fights on their own (": " 正在自動戰鬥（",
    "Selected ": "已選取 ",
    " — click an enemy or the ground.": " － 請點擊敵人或地面。",
    " — enemy/ground, or H Hold / A Automatic.": " － 點擊敵人／地面，或按 H 堅守／A 自動。",
    "attack_mode_nearest": "最近敵人",
    "attack_mode_weakest": "最弱敵人",
    "attack_mode_strongest": "最強敵人",
    "attack_mode_berserk": "狂暴",
    "attack_mode_protect": "保護",
    "attack_mode_defend": "防禦",
    "attack_mode_flank": "側翼",
    "attack_mode_flee": "逃跑",
    "attack_mode_random": "隨機",
    "attack_mode_manual": "手動",
}


def parse_si_dictionary():
    en_to_zh = {}
    raw_path = SI_ROOT / "SerpentIsle" / "item_name" / "textmsg_raw.txt"
    with open(raw_path, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            if ":" not in line or line.startswith("#") or line.startswith("%%"):
                continue
            _, v = line.split(":", 1)
            m = re.match(r"^(.+?)\(([0-9a-fA-F]+)\)\((.+)\)$", v.strip())
            if m:
                zh, en = m.group(1).strip(), m.group(3).strip()
                if zh and en:
                    en_to_zh.setdefault(en.lower(), zh)
                    en_to_zh.setdefault(en.replace("/", "").lower(), zh)
    return en_to_zh


def parse_bg_textflx():
    bg_shapes = {}
    bg_misc = {}
    debug_path = U7R_ROOT / "Redist" / "textflx_debug.txt"
    with open(debug_path, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            m1 = re.match(r"^\[(\d+)\] \(shape (\d+)\): (.*)$", line.strip())
            if m1:
                bg_shapes[int(m1.group(2))] = m1.group(3).strip()
            m2 = re.match(r"^\[(\d+)\] \(misc_name (\d+)\): (.*)$", line.strip())
            if m2:
                bg_misc[int(m2.group(2))] = m2.group(3).strip()
    return bg_shapes, bg_misc


def clean_u7_en(raw: str) -> str:
    # 去除 U7 格式標記如 a/dagger//s -> dagger
    if "/" not in raw:
        return raw
    parts = raw.split("/")
    if len(parts) >= 2 and parts[1]:
        return parts[1]
    return raw.replace("/", "")


def build_common_chars() -> str:
    # 基礎常用繁體中文字元集，確保動態組合或未在翻譯檔案出現的常見字也能正常渲染
    chars = (
        "的一是在不了有和人這中大為上個國我以要他時來用們生到作地於出就分對成會可主發年動同工也能下過子說產種面而方後多定行學法所民得經十三之進著等部度家電力裡如水化高自二理起小物現實加量都兩體制機當使點從業本去把性好應開它合還因由其些然前外天政四日那社義事平形相全表間樣與關各重新線內數正心反你明看原又麼利比或但質氣第向道命此變條只沒結解問意建月公無系軍很情者最立代想已通並提直題黨程展五果料象員革位入常文總次品式活設及管特件長求老頭基資邊流路級少圖山統接知較將組見計別她手角期根論運農指幾九區強放決西被干做必戰先回則任取據處隊南給色光門即保治北造百規熱領七海口東導器壓志世金增爭濟階油思術極交受聯什認六共權收證改清己美再採轉更單風切打白教速花帶安場身車例真務具萬每目至達走積示議聲報鬥完類八離華名確才科張信馬節話米整空元況今集溫傳土許步群廣石記需段研界拉林律叫且究觀越織裝影算低持音眾書布復容兒須際商非驗連斷深難近礦千週委素技備半辦青省列習響約支般史感勞便團往酸歷市克何除消構府稱太準精值號率族維劃選標寫存候毛親快效斯院查江型眼王按格養易置派層片始卻專狀育廠京識適屬圓包火住調滿縣局照參紅細引聽該鐵價嚴"
        "龍虎獅熊狼狐貓狗馬牛羊雞豬魚鳥蛇鷹鴉蜂蝶蟲樹花草木葉根果酒茶飯麵包肉湯餅糖鹽油水火風雷電冰霜雪雨雲霧星月日光影暗黑黑白紅藍綠黃紫金銀銅鐵鋼石玉晶寶珠劍刀斧錘弓箭矢盾甲盔靴袍衣帽袋箱櫃桌椅床門窗牆屋樓塔城鎮村島山洞橋船車路巷街店館院廟堂殿神魔鬼怪妖靈魂鬼神聖賢王公侯爵士農工商醫盜賊衛兵隊長將軍騎士法師牧師巫師智者勇者聖者守護者友誼會不列顛尼亞索沙利亞巨蛇之島月影城蒙利多城幼鹿城睡牛客棧自由山脈石心山脈"
        "請謝謝對不起早安午安晚安你好再見告辭請問姓名職業買賣販售治療解毒復活藥材藥水食物飲料房間再看看大人女士男女老少父母兄弟姊妹朋友敵人夥伴旅途冒險任務線索真相謀殺案兇手屍體現場馬廄市長警衛隊長鐵匠酒保旅店法術咒語施法材料黑珍珠血苔龍葵曼陀羅根大蒜人蔘蜘蛛絲硫磺灰安卡護符吊飾盒"
        "開啟關閉儲存讀取刪除確定取消返回繼續開始新遊戲選項離開製作人員沙盒模式贊助者遊行載入成功失敗錯誤警告提示負重金幣等級經驗生命魔力力量敏捷智力戰鬥魔法訓練耐力魅力陣營"
    )
    return "".join(sorted(set(chars)))


def main():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    (OUT_DIR / "Scripts").mkdir(parents=True, exist_ok=True)

    en_to_zh = parse_si_dictionary()
    bg_shapes, bg_misc = parse_bg_textflx()

    # 1. shapes.json
    SHAPE_OVERRIDES_ZH = {
        641: "鑰匙",
    }
    shapes_out = {}
    si_matched = 0
    extra_matched = 0
    for sid, en in sorted(bg_shapes.items()):
        if sid in SHAPE_OVERRIDES_ZH:
            shapes_out[str(sid)] = SHAPE_OVERRIDES_ZH[sid]
            extra_matched += 1
            continue
        if not en:
            continue
        zh = en_to_zh.get(en.lower()) or en_to_zh.get(en.replace("/", "").lower())
        if zh:
            si_matched += 1
        elif en in BG_EXTRA_SHAPES:
            zh = BG_EXTRA_SHAPES[en]
            extra_matched += 1
        else:
            cleaned = clean_u7_en(en)
            zh = en_to_zh.get(cleaned.lower()) or BG_EXTRA_SHAPES.get(cleaned)
            if zh:
                extra_matched += 1
        if zh:
            shapes_out[str(sid)] = zh

    with open(OUT_DIR / "shapes.json", "w", encoding="utf-8", newline="\n") as f:
        json.dump(shapes_out, f, ensure_ascii=False, indent=2)

    # 2. misc_names.json
    misc_out = {}
    for mid, en in sorted(bg_misc.items()):
        if mid in BG_EXTRA_MISC:
            misc_out[str(mid)] = BG_EXTRA_MISC[mid]
            continue
        if not en:
            continue
        zh = en_to_zh.get(en.lower()) or en_to_zh.get(en.replace("/", "").lower())
        if zh:
            misc_out[str(mid)] = zh

    with open(OUT_DIR / "misc_names.json", "w", encoding="utf-8", newline="\n") as f:
        json.dump(misc_out, f, ensure_ascii=False, indent=2)

    # 3. spells.json
    spells_out = {
        "circles": {str(k): v for k, v in CIRCLE_NAMES_ZH.items()},
        "reagents": REAGENTS_ZH,
        "spells": {
            str(sid): {"name": name, "desc": desc}
            for sid, (name, desc) in sorted(BG_SPELLS_ZH.items())
        },
    }
    with open(OUT_DIR / "spells.json", "w", encoding="utf-8", newline="\n") as f:
        json.dump(spells_out, f, ensure_ascii=False, indent=2)

    # 4. ui.json
    with open(OUT_DIR / "ui.json", "w", encoding="utf-8", newline="\n") as f:
        json.dump(UI_TRANSLATIONS, f, ensure_ascii=False, indent=2)

    # 5. common_chars.txt
    with open(OUT_DIR / "common_chars.txt", "w", encoding="utf-8", newline="\n") as f:
        f.write(build_common_chars() + "\n")

    print(f"Ported shapes: {len(shapes_out)} (SI={si_matched}, Extra={extra_matched})")
    print(f"Ported misc_names: {len(misc_out)}")
    print(f"Ported spells: {len(spells_out['spells'])}, circles: {len(spells_out['circles'])}, reagents: {len(spells_out['reagents'])}")
    print(f"Ported ui entries: {len(UI_TRANSLATIONS)}")


if __name__ == "__main__":
    main()
