**繁體中文** | [English](README.en.md)

# U7Revisited_ZH — 創世紀 VII 繁體中文高清重製版（Black Gate & Serpent Isle）

本專案為基於 [ViridianGames/U7Revisited](https://github.com/ViridianGames/U7Revisited) 延伸開發之繁體中文與高解析度寫實重製分支，主要支援 **《創世紀 VII：黑月之門》（Black Gate，`U7Revisited.exe`）**，並同步實驗性移植 **《巨蛇之島》（Serpent Isle，`SIRevisited.exe`，目前尚在開發移植中、尚未完成）**。

![U7Revisited 繁體中文與高清寫實畫面實機截圖](./screenshots/zh-tw-dialogue-preview.jpg)

> [!WARNING]
> **開發進度說明**：**《巨蛇之島》（Serpent Isle，`SIRevisited.exe`）目前仍處於開發移植階段，尚未完成**（部分場景、劇情腳本與遊戲邏輯仍在整合與修正中）。現階段完整可遊玩與發布獨立包之版本以 **《黑月之門》（Black Gate，`U7Revisited.exe`）** 為主。

## 主要強化內容

- **繁體中文完整支援**：整合台灣繁體中文介面、物品名詞、法術名稱、翻譯 Lua 對話腳本，以及高解析度無鋸齒字型（`NotoSansTC-SemiBold.ttf`）。
- **雙作獨立執行目標**：除完整可遊玩的 `U7Revisited.exe`（BG）外，於 CMake 新增實驗性 `SIRevisited`（`SERPENT_ISLE_MODE`，**Serpent Isle 尚未完成**），用於支援載入巨蛇之島地圖、腳本與獨立存檔目錄。
- **原版圖框高清真人頭像**：
  - **Black Gate（296 張）**：完整保留原版 `FACES.VGA` 裝飾圖框（石柱、樹藤、鐘乳石、金框等），內部嵌合 6× 高清寫實真人頭像；於 [DrawRealisticPortraitNative](Source/U7Globals.cpp) 採等比例完整容納（Contain-Fit）防止裁切邊框。
  - **Serpent Isle（178 張，尚未完成）**：對應蛇島角色高清真人頭像（含雙主角性別與夥伴幀號修正，配合 SI 移植進度持續調整）。
- **原版外框高清真人紙牌人像（Paperdolls）**：
  - BG（11 位）與 SI（5 位）裝備欄紙牌人像保留原版外框、左右小耳紋理、`CARRYING / STONES` 字樣與淡紫藍裝備槽引導線，並透過 `g_guiRenderTarget` 原版輪廓精準挖洞結合原生螢幕解析度渲染，確保裝備圖示、發光特效、按鈕與多視窗遮擋層級正確。
- **寫實 3D 角色與 PBR 材質**：包含 BG（200 張）與 SI（302 張，實驗性移植中）寫實 3D 人物貼圖及寫實 PBR 著色器。

> **重要安裝提醒**：本倉庫基於版權規範**不包含**原版商業遊戲資料檔。建置或遊玩前，請自行準備正版 DOS／GOG 版遊戲檔案並複製至：
> - 黑月之門（BG）：`Redist/Data/U7/`（須含 `STATIC/` 等完整資料夾）
> - 巨蛇之島（SI）：`Redist/Data/SI/`（須含 `STATIC/` 等完整資料夾）

## 參考來源與致謝（References & Credits）

本專案開發與在地化過程中參考及整合了以下相關開源專案與上游來源：

| 專案名稱 | GitHub 來源 URL | 參考版本（Branch / Commit） | 參考與整合說明 |
|---|---|---|---|
| **U7Revisited**（上游引擎本體） | https://github.com/ViridianGames/U7Revisited | `master @ 551aa27a` | 原版 3D 重製引擎主體架構與原始碼（ViridianGames） |
| **Ultima7-BG-zh-TW** | https://github.com/pmanyeh/Ultima7-BG-zh-TW | `main @ afdc217` | 黑月之門（BG）繁體中文介面、名詞與對話翻譯參考源（pmanyeh） |
| **Ultima7-SI-zh-TW** | https://github.com/pmanyeh/Ultima7-SI-zh-TW | `main @ 4fb85cf` | 巨蛇之島（SI）繁體中文介面、劇本與翻譯對照參考源（pmanyeh） |
| **Exult-for-zh** | https://github.com/pmanyeh/Exult-for-zh | `main @ 0e1b285a5` | Exult 繁體中文化字型渲染、編碼與控制符處理參考源（pmanyeh） |
