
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

本專案開發與在地化過程中參考及整合了工作目錄（`D:\github_games\`）下所有相關開源專案與上游來源：

| 專案名稱 | GitHub 來源 URL | 參考版本（Branch / Commit） | 參考與整合說明 |
|---|---|---|---|
| **U7Revisited**（上游引擎本體） | https://github.com/ViridianGames/U7Revisited | `master @ 551aa27a` | 原版 3D 重製引擎主體架構與原始碼（ViridianGames） |
| **Ultima7-BG-zh-TW** | https://github.com/pmanyeh/Ultima7-BG-zh-TW | `main @ afdc217` | 黑月之門（BG）繁體中文介面、名詞與對話翻譯參考源（pmanyeh） |
| **Ultima7-SI-zh-TW** | https://github.com/pmanyeh/Ultima7-SI-zh-TW | `main @ 4fb85cf` | 巨蛇之島（SI）繁體中文介面、劇本與翻譯對照參考源（pmanyeh） |
| **Exult-for-zh** | https://github.com/pmanyeh/Exult-for-zh | `main @ 0e1b285a5` | Exult 繁體中文化字型渲染、編碼與控制符處理參考源（pmanyeh） |
| **Worlds-of-Ultima-for-zh** | https://github.com/pmanyeh/Worlds-of-Ultima-for-zh | `master @ bf8816a` | 同工作區 Ultima 系列繁體中文化翻譯術語與在地化專案參考（pmanyeh） |

---

# Ultima VII: Revisited

Welcome to Ultima VII: Revisited, my attempt to write a replacement engine for Ultima VII: The Black Gate.

If you like this project, please consider supporting me!

https://ko-fi.com/viridiangames

https://www.patreon.com/c/viridiangames

<a href="https://www.youtube.com/watch?v=iDK5f3IkmrQ">
  <img width="1280" height="720" alt="image" src="https://github.com/user-attachments/assets/c85f4858-9468-4a19-8698-f62361a0df4a" />
</a>
(Click for a preview of coming attractions.)

## Installation and Running the Engine

To run this program, you will need to copy the contents of your original DOS ULTIMA7 folder to `/Data/u7`.  This
will allow the replacement engine to read in the maps and graphics from the original files.

- Locate your Ultima 7 game files (eg. `C:\Program Files (x86)\GOG Galaxy\Games\Ultima 7`)
![Typical GoG U7 folder](./screenshots/install-1.png)

- Copy ALL of these files, folders and subfolders into `./Data/U7` (*hint: look for the `U7.txt` file*)
![Project U7 Data folder](./screenshots/install-2.png)


## Developer Installation Notes

- Clone the project into a local folder using whatever git interface you prefer
- Copy the entire contents of your original DOS ULTIMA7 directory to `$(SolutionDir)/Redist/Data/U7/`

### Building with Meson (Cross-platform)

- Make sure you have the [Meson Build system](https://mesonbuild.com/) installed
- Run `meson setup build`, or if you want to generate a Visual Studio project, `meson setup --backend vs build`
- Run `meson compile -C build` to build the project
- Run the game from `Redist` so it can find its assets: `cd Redist && ../build/U7Revisited`

### Building on macOS

Use CMake to build both the game and the Ghost GUI editor on macOS.

**Required tools:**

- **Xcode Command Line Tools:** Apple Clang with C++17 support, Make, Git, and the macOS SDK. A full Xcode installation also provides these tools.
- **[CMake 3.15 or newer](https://cmake.org/download/):** Configures and builds the project, downloads raylib, and includes CTest for running the contract tests.

Meson, Ninja, and Python are not required for this workflow.

Install the Command Line Tools if they are not already installed, and finish the installer before continuing:

```bash
xcode-select --install
```

Install CMake from its website and make sure `cmake` and `ctest` are on your `PATH`. If you install the official CMake app in `/Applications`, you can add its tools to the current shell with:

```bash
export PATH="/Applications/CMake.app/Contents/bin:$PATH"
```

Alternatively, if you already use [Homebrew](https://brew.sh/), install CMake with:

```bash
brew install cmake
```

**Libraries provided by the project or macOS:**

- **raylib 5.0:** CMake downloads a checksum-verified source archive from GitHub and builds it for your Mac. Its GLFW window backend and audio/image dependencies are bundled with raylib.
- **Lua 5.4.7:** Built from the sources in `ThirdParty/lua`.
- **nlohmann/json:** Headers are included in `ThirdParty/nlohmann`.
- **Cocoa, IOKit, CoreVideo, CoreFoundation, and OpenGL:** System frameworks supplied by macOS and its SDK.

The first CMake configure requires internet access to download raylib.

**Build and run:**

Copy the contents of your original DOS Ultima VII: The Black Gate installation into `Redist/Data/U7/`. These game files are required to run the game; Ghost uses the editor assets already in `Redist`.

From the repository root, configure with the Makefiles generator and build:

```bash
cmake -S . -B build-cmake -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release
cmake --build build-cmake --parallel 4
```

The Makefiles generator uses the Make supplied by Apple's Command Line Tools. Keep `build-cmake` separate from any existing Meson build directory. Run the contract tests with:

```bash
(cd build-cmake && ctest --output-on-failure)
```

Mac executables stay in `build-cmake`. Launch either application from `Redist` so its relative asset paths resolve correctly:

```bash
# Game
(cd Redist && ../build-cmake/U7Revisited)

# Ghost GUI editor
(cd Redist && ../build-cmake/Ghost)
```

### Building with CMake (Windows & Linux)

**Windows:**
1. Install CMake (3.15 or higher) - Visual Studio 2019+ includes CMake support that you can install via the Visual Studio Installer. See [CMake projects in Visual Studio](https://learn.microsoft.com/en-us/cpp/build/cmake-projects-in-visual-studio?view=msvc-170) for details.
2. You MUST open "Developer Command Prompt for VS 2019" to get a console with cmake on your path! A normal Powershell or cmd.exe will not work!
3. CD to the project folder, and configure and generate build files:
    ```bash
      cd U7Revisted
      cmake -S . -B build
    ```
4. Open the new solution file in Visual Studio 2019+: `build/U7Revisited.sln`
5. Build the project using Visual Studio (Ctrl+Shift+B or Build → Build Solution) or F5 to build & debug
6. The Release executable will be automatically copied to `Redist/u7revisited.exe` after building

**Linux:**
1. Install CMake and required dependencies:
   ```bash
   sudo apt-get install cmake build-essential libgl1-mesa-dev libx11-dev libxrandr-dev libxi-dev libxcursor-dev libxinerama-dev
   ```
2. Configure and generate build files: `cmake -S . -B build -DCMAKE_BUILD_TYPE=Release`
3. Build the project: `cmake --build build -j$(nproc)`
4. The Release executable will be automatically copied to `Redist/u7revisited` after building

## Controls:

- `WASD`:  Move around.
- `Q/E`:  Rotate left and right.
- `Mousewheel`:  Zoom in/Zoom out.
- To teleport to a location, left-click there in the minimap.
- Double-left-click on an NPC to attempt to talk to them (not all NPCs work yet)
- Double-right-click on a container to open it and view its contents (NPCs are considered containers)
- Press +/- on the keypad to slow down/speed up time.  Press Enter on the keypad to advance time one hour.
- Press `ESC` to exit.

This is an open source project, which means that you can grab the source files from github.com/viridiangames and
build it yourself!

## Sandbox Mode

Sandbox is the "debug" mode and has extra options available for building and testing the world. You can make changes and save them to work on the game from inside the game!  The red square in the upper left corner toggles NPC pathfinding.

- LMB - Clicking on objects, NPCs or floor tiles prints debug info
- LDBL - Left double clicking calls Interact() on objects/NPCs
- F1 Toggles the Shape Editor Tool
- F7 Toggles black outline borders and dragging of static objects
- F8 Toggles Lua debug for extra logging
- F9 Toggles debug bounding boxes
- F10 Toggles pathfind costs shown by coloring tiles
- F11 Toggles green highlights for scripted objects
- -> Right arrow skips ahead time to the next hour

**FEEDBACK IS WELCOME BOY HOWDY IS IT WELCOME!**

The best way to give feedback is to send it to my email address anthony.salter@gmail.com and put `Revisited` in
the subject line.

Have fun, and Rule Britannia.
