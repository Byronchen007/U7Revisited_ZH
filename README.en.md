[繁體中文](README.md) | **English**

# U7Revisited_ZH — Ultima VII Traditional Chinese & HD Realistic Remaster (Black Gate & Serpent Isle)

This project is a Traditional Chinese localization and high-definition realistic remaster fork based on [ViridianGames/U7Revisited](https://github.com/ViridianGames/U7Revisited). It primarily supports **Ultima VII: The Black Gate (`U7Revisited.exe`)**, alongside an experimental port of **Ultima VII Part Two: Serpent Isle (`SIRevisited.exe`, currently a work-in-progress and not yet complete)**.

![U7Revisited Traditional Chinese & HD Realistic In-Game Screenshot](./screenshots/zh-tw-dialogue-preview.jpg)

> [!WARNING]
> **Development Status**: **Serpent Isle (`SIRevisited.exe`) is currently under active porting and is not yet complete** (some maps, story scripts, and gameplay logic are still being integrated and fixed). At this stage, the playable release and standalone portable package focus on **The Black Gate (`U7Revisited.exe`)**.

## Key Enhancements

- **Full Traditional Chinese (zh-TW) Support**: Integrates Traditional Chinese UI, item names, spell names, localized Lua dialogue scripts, and high-resolution anti-aliased CJK font rendering (`NotoSansTC-SemiBold.ttf`).
- **Dual Standalone Build Targets**: In addition to the playable `U7Revisited.exe` (BG), CMake adds an experimental `SIRevisited` target (`SERPENT_ISLE_MODE`, **Serpent Isle is not yet complete**) for loading Serpent Isle maps, scripts, and separate save directories.
- **HD Realistic Portraits with Original Frames**:
  - **Black Gate (296 portraits)**: Preserves the original `FACES.VGA` decorative frames (stone pillars, vines, stalactites, gilded frames, etc.) with 6× scaled sharp borders surrounding HD realistic portraits; rendered via Contain-Fit in [DrawRealisticPortraitNative](Source/U7Globals.cpp) to prevent border cropping.
  - **Serpent Isle (178 portraits, work-in-progress)**: HD realistic character portraits for Serpent Isle (including corrected Avatar gender and companion frame mappings).
- **HD Realistic Paperdolls with Original Borders**:
  - Preserves the original paperdoll frames, side textures, `CARRYING / STONES` labels, and equipment slot connector lines for BG (11 characters) and SI (5 characters), combining native-resolution background rendering with exact `g_guiRenderTarget` silhouette cutout so equipment icons, glow overlays, buttons, and window Z-ordering stay accurate.
- **Realistic 3D Characters & PBR Materials**: Includes 200 BG and 302 SI (experimental) realistic 3D character sprite sheets along with realistic PBR shaders.

> **Important Installation Notice**: Due to copyright restrictions, this repository **does not** include original commercial game data files. Before building or playing, copy your legally owned DOS/GOG Ultima VII files into:
> - The Black Gate (BG): `Redist/Data/U7/` (must include `STATIC/` and original subfolders)
> - Serpent Isle (SI): `Redist/Data/SI/` (must include `STATIC/` and original subfolders)

## References & Credits

This project references and builds upon the following open-source projects and upstream sources:

| Project | GitHub Source URL | Reference Version (Branch / Commit) | Notes |
|---|---|---|---|
| **U7Revisited** (Upstream Engine) | https://github.com/ViridianGames/U7Revisited | `master @ 551aa27a` | Core 3D remake engine architecture and source code (ViridianGames) |
| **Ultima7-BG-zh-TW** | https://github.com/pmanyeh/Ultima7-BG-zh-TW | `main @ afdc217` | Traditional Chinese localization reference for The Black Gate (pmanyeh) |
| **Ultima7-SI-zh-TW** | https://github.com/pmanyeh/Ultima7-SI-zh-TW | `main @ 4fb85cf` | Traditional Chinese localization reference for Serpent Isle (pmanyeh) |
| **Exult-for-zh** | https://github.com/pmanyeh/Exult-for-zh | `main @ 0e1b285a5` | CJK font rendering, encoding, and control-code handling reference (pmanyeh) |
