# Kinetic Slash UI (GHWT:DE)

A 16:9 widescreen frontend & setlist UI overhaul for **Guitar Hero World Tour: Definitive Edition**.

![Kinetic Slash UI Main Menu](assets/preview_mainmenu.png)

## Features
- Redesigned Main Menu, Quickplay / Career Mode Select, Difficulty Select, Practice Mode, Options, Pre-Song Quickplay Options, and native Menu Popup theme.
- 16:9 widescreen Setlist with per-song star ratings, custom gold FC medal icon (`kinetic_fc_medal.img.xen`), and comma-formatted high scores for all 5 difficulties (Beginner through Expert).
- Uniform-size ellipsis truncation on unselected long titles with smooth marquee scrolling on focus.
- Native integration with [CustomFolderBrowser](https://github.com/rolandostar/ghwtde-custom-folder-browser) for nested Custom Songs folder navigation.
- Event-driven QScript hooks (zero background polling watchers).

## Installation
1. Download the latest release ZIP (or build it below).
2. Extract the `KineticSlashUI/` folder into `<GHWTDE>/DATA/MODS/`.
3. Launch GHWT:DE.

## Building from Source
Requires Node.js and [Guitar Hero SDK (GHSDK)](https://gitgud.io/fretworks/guitar-hero-sdk):
```bash
GHSDK_PATH=/path/to/guitar-hero-sdk ./scripts/build.sh
```

## AI Disclosure
Gemini 4 Neon was the main driver for writing the QScript and debugging engine quirks — sorry for the slop, though everything has been tested and verified in-game.
