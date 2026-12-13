# 創世紀 7：黑月之門重製版 (U7Revisited) 繁體中文翻譯規範

本文件移植自 `D:\github_games\Ultima7-SI-zh-TW\Translation_Guide.md`，並針對《創世紀 7：黑月之門》(The Black Gate) 與 `U7Revisited` 的 Lua 腳本及引擎架構進行調整。

---

## 一、特殊文本翻譯規則

1. **對話引號**：NPC 的對話內容統一使用全形引號「」取代原本的英文引號 `\"`。
2. **魔法咒語**：施放魔法的咒語（例如 `An Zu`, `In Mani Ylem`, `Vas Kal An Mani Corp` 等）**保持原汁原味的英文**，不翻譯成中文。
3. **控制字元與特殊符號**：
   - 保留 `~`、`~~`、`*`、`^` 等腳本／排版控制符號（Lua 字串中若有 `~~` 換頁／分段記號或 `*` 暫停記號請保留）。
   - 英文句尾引號替換為對應全形中文標點：`."` ➔ `。」`、`?"` ➔ `？」`、`!"` ➔ `！」`。
4. **未翻譯英文人名與地名格式**：
   - 尚未翻譯的英文人名（如 `Iolo`, `Shamino`, `Dupre`, `Christopher`, `Inamo`, `Petre`）與地名（如 `Trinsic`, `Britain`, `Minoc`, `Jhelom`）維持原文，並在英文單字前後各保留一個半形空白，但若緊接標點符號或原本已有空白則不重複加空白（例如：「我是 Iolo，很高興見到你，聖者。」或「歡迎來到 Trinsic 。」）。
   - 字串拼接變數時注意保留空白，例如：`"「你好， " .. player_name .. "！」"`。
5. **對話選項「三位一體」一致性**：
   - Lua 腳本中的 `add_answer("...")`、`if var == "..."`（判斷式）與 `remove_answer("...")` 三處字串**必須完全一模一樣**。
   - 常用 UI 選項必須嚴格遵守對照表（`name -> 姓名`、`job -> 職業`、`bye -> 告辭` 等），不得擅自改為「名字」或「再見」。
   - 是非對話 `ask_yes_no(...)` 由引擎本地化層自動提供「是」／「否」，不需改動呼叫簽章。
6. **性別與語氣判定**：
   - `get_lord_or_lady()` 在中文模式下由引擎回傳「大人」／「女士」；若腳本內另有 `is_player_female()` 分支，請配合調整中文稱謂與語氣。
7. **存檔編碼要求**：
   - 所有本地化 `.json`、`.lua`、`.txt` 檔案必須存為 **UTF-8（無 BOM）**。

---

## 二、常用 UI 選項對照表（必須嚴格遵守）

| 英文原詞 | 中文譯名 |
|---|---|
| `name` | `姓名` |
| `job` | `職業` |
| `bye` | `告辭` |
| `heal` | `治療` |
| `spells` | `法術` |
| `reagents` | `藥材` |
| `potions` | `藥水` |
| `cure poison` | `解毒` |
| `resurrect` | `復活` |
| `food` | `食物` |
| `drink` | `飲料` |
| `room` | `房間` |
| `buy` | `買賣` |
| `sell` | `販售` |
| `nothing` | `再看看` |
| `yes` / `no` | `是` / `否` |
| `milord` / `milady` | `大人` / `女士` |

---

## 三、專有名詞與地名對照

### 核心名詞與稱謂
- **Avatar** ➔ **聖者**
- **Lord British** ➔ **不列顛王**
- **The Guardian** / **Guardian** ➔ **守護者**
- **Fellowship** ➔ **友誼會**
- **Triad of Inner Strength** ➔ **內在力量的三位一體 ( Triad of Inner Strength )**
- **Strive For Unity** ➔ **致力合一 ( Strive For Unity )**
- **Trust Thy Brother** ➔ **信賴你的兄弟 ( Trust Thy Brother )**
- **Worthiness Precedes Reward** ➔ **價值先行於報償 ( Worthiness Precedes Reward )**
- **Moongate** ➔ **月之門**
- **Orb of the Moons** ➔ **月之寶珠**
- **Blackrock** ➔ **黑石**
- **The Black Gate** ➔ **黑月之門**
- **Britannia** ➔ **不列顛尼亞**
- **Sosaria** ➔ **索沙利亞**
- **Empath Abbey** ➔ **共情修道院**
- **Meditation Retreat** ➔ **冥想靜修院**
- **Lyceaum** ➔ **Lyceaum**
- **murders** / **murder** ➔ **謀殺案** / **謀殺**
- **Emp** ➔ **森靈**
- **Field** ➔ **力場**

### 施法材料（八大藥材）
- **Black Pearl** ➔ **黑珍珠**
- **Blood Moss** ➔ **血苔**
- **Nightshade** ➔ **龍葵**
- **Mandrake Root** ➔ **曼陀羅根**
- **Garlic** ➔ **大蒜**
- **Ginseng** ➔ **人蔘**
- **Spider Silk** ➔ **蜘蛛絲**
- **Sulfurous Ash** ➔ **硫磺灰**

---

## 四、U7Revisited 本地化覆蓋架構與工作流程

1. **語系切換**：於 `Redist/Data/engine.cfg` 設定 `language = zh-TW`（設為 `en` 即可切回原版英文）。
2. **物件／雜項／法術／UI 翻譯**：
   - `Redist/Data/Localization/zh-TW/shapes.json`
   - `Redist/Data/Localization/zh-TW/misc_names.json`
   - `Redist/Data/Localization/zh-TW/spells.json`
   - `Redist/Data/Localization/zh-TW/ui.json`
   - 以上皆透過顯示層查表覆蓋，不改動引擎內部用於邏輯比對的英文名稱（如 `surf`, `rug`, `Egg`）。
3. **Lua 腳本覆蓋（`Scripts/`）**：
   - 切勿直接修改 `Redist/Data/Scripts/*.lua` 英文原檔。
   - 欲翻譯特定 NPC 或事件腳本，請將原檔複製至 `Redist/Data/Localization/zh-TW/Scripts/<原檔名>.lua` 並翻譯對話與選項字串（保持 Lua 函式名稱與邏輯不變）。
   - 引擎啟動載入腳本時會自動優先載入本地化目錄下的同名檔案。
   - `Localization::Init` 會自動掃描本地化目錄下的 `.json`、`.lua`、`.txt` 與 `GUI/*.ghost` 產生所需字集並從 `Redist/Data/Fonts/NotoSansTC-VF.ttf` 烘焙字型圖集。
