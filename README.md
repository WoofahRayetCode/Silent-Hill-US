# Silent Hill — Native PC Port

A native Windows x64 port of **Silent Hill (PlayStation, USA, SLUS-00707)** in the same
GitHub folder as `ATV-Offroad-Fury-US`. The game runs as a normal Windows program
(`SilentHillPC.exe`), built from the Silent Hill PSX decompilation with the
[SlickAmogus/sh1pc](https://github.com/SlickAmogus/sh1pc) PC port. No emulator, no BIOS,
no original PlayStation executable is run.

The ready-to-play port is in `Silent-Hill-PC/`. The source is in `upstream-sh1pc/`.

![Silent Hill title screen](screenshots/01-title-screen.jpg)

## Screenshots

All captures are from the running port at 1280x720. `screenshots/` holds the files.

| | |
| --- | --- |
| ![Title screen, 4:3 menus pillarboxed on a 16:9 window](screenshots/01-title-screen.jpg) | ![Opening movie, Lisa, 4:3 aspect kept](screenshots/02-opening-movie.jpg) |
| **Title screen.** Hor+ widescreen with the 2D menus kept at 4:3. | **Opening movie.** FMV keeps its own 4:3 aspect in Hor+ mode. |
| ![Harry on the foggy bridge in Old Silent Hill](screenshots/03-foggy-streets.jpg) | ![Harry facing an Air Screamer](screenshots/04-air-screamer.jpg) |
| **Foggy streets.** 16:9 picture fills the window, with the minimap top left. | **Air Screamer.** First enemy on the street. |
| ![Stretch mode with the performance OSD top right](screenshots/05-stretch-mode-and-perf-osd.jpg) | |
| **Stretch mode and Perf OSD.** Pillarboxing set to **Stretch** fills the window; **Perf OSD** top right shows FPS, frame time and the frame-time graph. | |

## What a fresh clone does not include

A fresh clone contains the ready-to-play package (`Silent-Hill-PC/` without the disc
image and your config), the launchers, scripts, patches, screenshots and licenses. It
does not contain:

- `Silent-Hill-PC\gamedata\Silent Hill (USA).bin`: the game disc image. Put your own
  USA disc image there (see **Status** below).
- `Silent-Hill-PC\config.cfg`: your local settings and RetroAchievements account name
  and connect token. Copy `Silent-Hill-PC\config.cfg.example` to `config.cfg`, or let
  the launcher create it. The game writes saves and logs here too.
- `upstream-sh1pc/`: after `git clone`, run
  `git submodule update --init --recursive` to get the upstream source. The local
  changes (Stretch entry, Perf OSD, movie stretch patch) are in `patches/`; run
  `bash scripts/apply_patches.sh` once to apply them. `scripts/rebuild.sh` does this
  for you.
- `msys2/`: the portable build toolchain. `scripts/setup_msys2.sh` creates it if you
  want to rebuild from source.

## Status

The disc image is imported and verified. `Silent Hill (USA).zip` (587 MB) was unpacked to
`Silent-Hill-PC\gamedata\Silent Hill (USA).bin` (616,494,480 bytes, raw 2352-byte
sectors, boot serial `SLUS_007.07`). Its hashes match the Redump USA entry
(`redump.org/disc/137`):

- MD5 `b52500eea7d7d04a6a81b0efe88955e1`
- SHA1 `34278d31d9b9b12b3b5db5e45bcbe548991ecbc7`
- CRC32 `1d4a3ff7`

The game starts and plays: title screen, opening cutscene and gameplay were seen on
screen, and keyboard input works. Audio, physical controllers and live
RetroAchievements sign-in were not tested.

To import the disc again from a zip, run in Git Bash from this folder:

```bash
bash scripts/import_disc.sh
```

The script unzips the `.bin`, checks it is a raw 2352-byte-sector dump, and copies it to
`Silent-Hill-PC\gamedata\Silent Hill (USA).bin`. It also prints the MD5 and SHA1 and
checks them against the Redump USA values. Put the zip in the project folder, or pass
its path: `bash scripts/import_disc.sh "D:\path\to\Silent Hill (USA).zip"`.

A plain 2048-byte `.iso` does not work: it lacks the audio and video streams. Use a raw
2352-byte-sector `.bin` (Redump zip). USA, PAL and NTSC-J discs all work, but this
project was set up for the USA disc.

## Play

| Launcher | What it does |
| --- | --- |
| **`Silent Hill Launcher.bat`** | **Recommended.** Choose controller, resolution, video options and RetroAchievements sign-in, then Play. |
| `Play Silent Hill.bat` | Starts the game directly with the saved `config.cfg`. |

The port creates `Silent-Hill-PC\config.cfg` on first run. A tuned default is in
`Silent-Hill-PC\config.cfg.example`: copy it to `config.cfg` to start with 1280x720,
60 FPS, Hor+ widescreen and the OSD off. `config.cfg` is not tracked in git because it
stores your RetroAchievements account name and token. Saves go in
`Silent-Hill-PC\gamedata\save\`. Logs go in `Silent-Hill-PC\`.

## Features

All three requested features come from the upstream port and are active in this package.
No new engine code was written for them; this project selects, configures, and packages
the port.

### RetroAchievements

- Built with the official `rcheevos` library (softcore only).
- Matches your own disc image by hash to the official **Silent Hill (PlayStation)** set
  (RA game ID 11252: 66 achievements, 666 points). USA, PAL, NTSC-J and fan-translation
  discs are recognized.
- Sign in: `Silent Hill Launcher.bat` → **RetroAchievements** → user name and password.
  The launcher stores the account name and a connect token (never the password) in
  `config.cfg`. You can also edit `config.cfg`:

  ```ini
  retroachievements = 1
  ra_username = YourName
  ra_token = YourConnectToken
  ```

  Other keys: `ra_sfx = xbox|playstation|steam` (unlock sound), `ra_hash_override`
  (only if a disc is not recognized), `ra_spectator = 1` (local test only, nothing is
  submitted).
- In game: unlock toasts, progress/challenge trackers, rich presence, and an Achievements
  screen from the title menu. `F10` quick options and the launcher show the status.
- RetroAchievements is on in the included `config.cfg`. It stays idle until you sign in.

### Controllers

- Xbox 360/One/Series, PlayStation 3/4/5 (DualShock 4 and DualSense, including the
  touchpad on puzzles), Switch Pro / Joy-Con / Switch 2, 8BitDo and generic pads, USB and
  Bluetooth, through SDL3 with `gamecontrollerdb.txt`.
- Button prompts match the connected controller.
- Remap every action in **Launcher → Controls** (keyboard and controller, classic and
  alternate-camera schemes). Vibration works through the launcher's options.
- Keyboard works at the same time as the controller.

### Resolutions and aspect ratios

- Any window or render resolution. Common presets in the launcher: 1024x768, 1280x720,
  1366x768, 1600x900, 1920x1080, 2560x1440, 3840x2160, plus ultrawide 2560x1080 and
  3440x1440 (21:9). You can type any width and height in `config.cfg`.
- Windowed, exclusive fullscreen and borderless fullscreen (`fullscreen = 0|1|2`).
- Aspect ratios:
  - `widescreen_mode = 0` — pillarbox 4:3 (original framing).
  - `widescreen_mode = 1` — Hor+ (default): wider field of view on 16:9, 21:9 and wider.
  - `widescreen_mode = 2` — stretch the 4:3 picture to fill the window (no Hor+ widening).
  - `menu_pillarbox = 1` — keep 2D menus in 4:3 on widescreen; 0 = stretch menus to fill.
  - **Stretch to the window:** in `Silent Hill Launcher.bat`, set **Pillarboxing** to
    **Stretch**. This writes `widescreen_mode = 2` and `menu_pillarbox = 0`, so 3D
    gameplay, the title screen, the 2D menus and the full-motion movies (cutscenes)
    fill the whole window at any aspect ratio (4:3, 16:9, 16:10, 21:9). The picture is
    stretched, not widened. This project added the **Stretch** entry to the Windows
    launcher and a small patch to the movie draw code (`src/fmv/fmv_player.cpp`, saved
    as `patches/fmv-stretch-mode.patch`) so movies stretch in mode 2. In the other
    modes movies keep their own aspect ratio. The patched `SilentHillPC.exe` is built
    from source with the included portable MSYS2.
    - `native_resolution = 1` — render at the original PSX modes (320x224 etc.).
  - `vsync = 0|1|-1`, `refresh_rate` (fullscreen), `fps_cap = 30|60|0` (PSX-accurate,
    smooth, uncapped). `F10` quick options changes graphics live while playing.
  - **Performance OSD:** in `Silent Hill Launcher.bat`, set **Perf OSD** to **Top Left**,
    **Top Right**, **Bottom Left** or **Bottom Right** (default **Off**). This writes
    `fps_display = 0|1|2|3|4` in `config.cfg`. The overlay shows the frame rate, the
    average frame time in milliseconds and a graph of the last 60 frame times
    (green = 36 ms or faster, yellow = up to 55 ms, red = slower). The in-game quick
    menu has the same setting under **Debug Actions → FPS Display**.

## Tools researched

| Tool | Role | Used here |
| --- | --- | --- |
| [SlickAmogus/sh1pc](https://github.com/SlickAmogus/sh1pc) | Silent Hill decompilation + native PC port source (GPL-3.0 for the port) | Yes — `upstream-sh1pc/` (branch `pc-port`) and release `final-beta` (`SHPC_rt-2026.12.19.7.zip`) |
| [shdecompilations/silent-hill-decomp](https://github.com/shdecompilations/silent-hill-decomp) | Matching PSX decompilation (USA v1.1, 100% matched) the port is built on | Part of the sh1pc tree |
| [redump.org/disc/137](http://redump.org/disc/137/), Redump hash list | Known-good MD5/SHA1/CRC32 for the USA disc | `scripts/import_disc.sh` and `scripts/verify.sh` check the hashes |
| PsyCross (SlickAmogus fork) | PSX SDK hardware layer: GPU, SPU, CD-ROM | Submodule `pc_port/PsyCross` |
| SDL2 / SDL3 (sdl2-compat) + libusb | Window, input, controllers | Bundled DLLs + `gamecontrollerdb.txt` |
| rcheevos | RetroAchievements client library | Submodule `pc_port/third_party/rcheevos`, compiled into the exe |
| OpenAL Soft | Audio output and 3D positional sound | Bundled `libopenal-1.dll` |
| libjpeg-turbo | FMV decoding | Bundled `libjpeg-8.dll` |
| MSYS2 MinGW-w64 GCC, CMake, Ninja | Build toolchain for the source build | Portable copy in `msys2/msys64` (set up by `scripts/setup_msys2.sh`), used to build the patched exe |
| librashader, ANGLE/Vulkan/SwiftShader | Optional post-process shaders and fallback renderers | Bundled DLLs |

Other Silent Hill ports and tools researched and not chosen:

- [PSXRecomp](https://github.com/RetroPortingToolKit/psxrecomp) — static-recompilation
  framework for PS1. It reads the MIPS code from a PS-X EXE and writes C. It is beta and
  uses a separate runtime and its own game setup per title.
- [otavix010/silent-hill-pc](https://github.com/otavix010/silent-hill-pc) — PSXRecomp
  port of Silent Hill. PAL only (SLES-01514), no RetroAchievements.
- `keklick1337/silent-hill-pc` — from-scratch engine, USA v1.1 only.
- [SilentEngine](https://github.com/Sezzary/SilentEngine) — early C++ engine port from
  the decompilation.
- [sh1pc releases](https://github.com/SlickAmogus/sh1pc/releases) — the release used here
  is `SHPC_rt-2026.12.19.7` (`d05dc76`, same code as `0.95 Final Beta`).

sh1pc was chosen because it supports the USA disc and already implements
RetroAchievements, modern controllers and all resolution/aspect-ratio options.

Note on method: this is **not** a static recompilation like the ATV project. It is a
source port built from the decompiled C code with PsyCross as the PSX hardware layer.
The result is the same to the player: a normal native Windows executable.

## Decompile then recompile?

The port is already the result of "decompile, then compile". The decompilation is 100%
matched for USA v1.1, and `SilentHillPC.exe` plus `maps/*.dll` are compiled from that C
source. There is no extra recompile step that uses the disc image:

- The disc is read at run time as **game data** only (textures, models, sounds, movies,
  text). Game code and map code are compiled native code in the package.
- A static recompiler (PSXRecomp) would translate the original MIPS binary of the disc
  instead. That gives the same native C result that the decompilation already gives,
  with less added support (no RetroAchievements, no controller remap, USA disc not
  targeted). So it would not help this port.
- Decompiling more or recompiling the disc again would not change behavior. If the disc
  hash changes, the disc is not the USA Redump image; run `bash scripts/verify.sh`.
- If you want to change the code, rebuild from source (`scripts/rebuild.sh` after
  installing MSYS2). The code build does not read the disc image.

## What was verified

| Check | Result |
| --- | --- |
| Package files | `SilentHillPC.exe`, `SilentHillPC_Launcher.exe`, SDL2/SDL3 DLLs, maps, fonts, RetroAchievements symbol files present |
| Executable | `SilentHillPC.exe --help` exits 0 and prints the port banner |
| RetroAchievements build | `rcheevos` code and strings are in the release exe; launcher RetroAchievements window opens (enable box, user name, password, Sign in, PlayStation unlock sound) |
| Disc import | `scripts/import_disc.sh` unpacked the zip to `gamedata\Silent Hill (USA).bin`, 616,494,480 bytes, raw 2352-byte sectors |
| Disc hash | MD5 and SHA1 match Redump Silent Hill (USA) SLUS-00707; zip passed `unzip -t` |
| Launcher | Shows `SLUS-00707 — NTSC-U (USA)`, resolution 1280x720, windowed, 60 FPS limit, Controls and RA buttons |
| Game run (seen on screen) | Content warning, KCET logo, intro movie, title screen, opening cutscene, then gameplay: Harry on the foggy Old Silent Hill street with snow. Widescreen Hor+ picture fills the window; 2D menus pillarbox to 4:3 |
| Input (seen on screen) | Space opens the inventory; pause menu (Continue / Quick Menu / Save / Load / Option / Exit) opens and Continue resumes; holding Up walks Harry forward and the camera follows |
| Stretch option | Launcher **Pillarboxing → Stretch** saves `widescreen_mode = 2` and `menu_pillarbox = 0`; title screen, 3D gameplay and the opening cutscene movie filled the whole 1280x720 window with no bars (seen on screen with the rebuilt exe) |
| Performance OSD | Launcher **Perf OSD → Top Right** saves `fps_display = 2` and starts the game; in gameplay the top-right corner showed the overlay: frame rate, frame time in ms and the frame-time graph (seen on screen) |
| Screenshots | Captured in game at 1280x720 from the running port (`screenshots/`): title screen, opening movie, foggy streets, Air Screamer, and Stretch mode with Perf OSD (60 FPS shown) |
| Portable MSYS2 + rebuild | `msys2/msys64` installed in the project; source built with `build.sh` and the patched exe and map DLLs copied to `Silent-Hill-PC/` |
| Audio | Not checked by ear |
| Live RetroAchievements sign-in, physical controllers, full playthrough | Not tested |

## Folder layout

| Path | Contents |
| --- | --- |
| `Play Silent Hill.bat`, `Silent Hill Launcher.bat` | Top-level launchers |
| `Silent-Hill-PC/` | Ready-to-play port: `SilentHillPC.exe`, `SilentHillPC_Launcher.exe`, DLLs, `maps/`, `gamedata/` (put the `.bin` here), `licenses/`, `config.cfg` |
| `upstream-sh1pc/` | Upstream source (decompilation + `pc_port/`), PsyCross and rcheevos submodules. A git submodule pinned to the upstream commit |
| `patches/` | Local source changes: `silent-hill-pc-local-changes.patch` (Performance preset and preset defaults, Release -O3 / x86-64-v3 build flags, RetroAchievements read lookup, launcher Stretch + Perf OSD, movie stretch, performance overlay, config default), `psycross-local-changes.patch` (vblank wait without a busy spin in `PsyX_WaitForTimestep`; GTE hot-path speedups) and `fmv-stretch-mode.patch` (movie stretch only) |
| `screenshots/` | Captures from the running port: title, opening movie, streets, Air Screamer, Stretch mode with Perf OSD |
| `msys2/msys64/` | Portable MSYS2 with the MinGW-w64 build packages (gitignored; make it with `scripts/setup_msys2.sh`) |
| `scripts/apply_patches.sh` | Apply `patches/silent-hill-pc-local-changes.patch` to `upstream-sh1pc/` and `patches/psycross-local-changes.patch` to its PsyCross submodule |
| `scripts/import_disc.sh` | Extract the Redump zip into `gamedata` |
| `scripts/setup_msys2.sh` | Download portable MSYS2 into `msys2/msys64` and install the build packages |
| `scripts/rebuild.sh` | Rebuild from source with the portable MSYS2 |
| `scripts/verify.sh` | Check package files, exe, RA build and disc size |

## Rebuild (optional)

The prebuilt binaries need no build. After a fresh clone, get the source and the local
patches first:

```bash
git submodule update --init --recursive
bash scripts/apply_patches.sh
```

To rebuild the exe from source:

1. If `msys2/msys64` is missing, run `bash scripts/setup_msys2.sh`. It downloads the
   MSYS2 base archive, unpacks it to `msys2/msys64`, and installs
   `mingw-w64-x86_64-gcc cmake ninja SDL2 openal libjpeg-turbo pkgconf ffmpeg`.
2. Run `bash scripts/rebuild.sh`. It applies the local patches if needed, runs
   `upstream-sh1pc/pc_port/build.sh` inside the portable MSYS2, then copies the new
   `SilentHillPC.exe` and map DLLs into `Silent-Hill-PC/`. The build uses Release
   (`-O3`), `-march=x86-64-v3` and links the rcheevos and Lua static libraries with
   LTO. If you already have an old build folder, delete
   `upstream-sh1pc/pc_port/build/CMakeCache.txt` (or run `./build.sh configure`) so
   the new build type and flags apply.

The launcher is a separate .NET Framework project in
`upstream-sh1pc/pc_port/launcher/SilentHillPC_Launcher/`. Build it with MSBuild
(Release) and copy the output exe to `Silent-Hill-PC/SilentHillPC_Launcher.exe`.

The local changes to upstream source are:

- the launcher **Stretch** entry and **Perf OSD** dropdown (`pc_port/launcher/`);
- the movie stretch patch (`pc_port/src/fmv/fmv_player.cpp`, also saved as
  `pc_port/patches/fmv-stretch-mode.patch`);
- the performance overlay (`pc_port/src/pc_freecam_hud.c`: FPS, frame time in ms and
  the frame-time graph, using the existing `fps_display` corner setting);
- the **Enhanced: Performance** preset (60 FPS cap, 0.75 render scale on 4K
  screens) and the preset defaults for view culling (on for Low Spec and Normal)
  and volumetric fog (off for Performance) in the launcher and game preset tables
  (`pc_port/launcher/Form1.Simple.cs`, `pc_port/src/pc_config.c`,
  `pc_port/include/pc_config.h`, `src/screens/options/options.c`, plus the
  launcher's `Loc.Strings.Simple.cs`);
- the Release build flags (`pc_port/CMakeLists.txt`): Release (`-O3`) is the default
  build type, code targets `x86-64-v3` (AVX2, FMA, BMI1/2), and Release keeps
  minimal debug info (`-g1`). LTO is on for the rcheevos and Lua static libraries
  only. It is not used for the exe or PsyCross: with binutils 2.47 and GCC 16,
  LTO exports their symbols with a placeholder RVA (`0xC0000000`), which breaks
  the map DLL import library and the RetroAchievements symbol lookup;
- the RetroAchievements memory lookup (`pc_port/src/pc_retroachievements.c`):
  `Pc_RaReadMemory` binary-searches the sorted region table instead of scanning
  all 1,600+ entries on every read (the Phase 2 sampling profile put 7% of
  process CPU in that loop). The built-in fallback map is sorted as well;
- the PsyCross vblank wait (`pc_port/PsyCross/src/PsyX_main.cpp` and
  `src/render/PsyX_framegen.inc`, saved as `patches/psycross-local-changes.patch`):
  `PsyX_WaitForTimestep` waited in a busy loop (`YieldProcessor`) and held a full
  CPU core while the game waited for the next vblank tick. The interrupt thread
  now sets an event on each tick. The wait sleeps on that event, or on a
  high-resolution waitable timer when a synthesized frame of the frame
  interpolation is due first. The old spin loop stays as fallback when the event
  cannot be created, and for the last part of the wait when no sub-millisecond
  timer exists;
- the PsyCross GTE hot paths (`pc_port/PsyCross/src/gte/PsyX_GTE.cpp`,
  `src/psx/inline_c.c`, `src/gpu/PsyX_GPU.cpp`, same patch): inline leading-zero
  count (`__builtin_clz`) and divide helpers; RTPS/RTPT load V0 once and run the
  PGXP / view-space / whole-map post pass only when a consumer needs it;
  `MFC2`/`MTC2`/`CTC2` (and their `_S` forms) use table-driven fast paths, with
  cold helpers for the rare register side effects; and the per-prim GTE depth
  and alpha lookup is one probe instead of two. Results stay bit-identical to the old code (randomized old-vs-new
  register harness);
- the default `fps_display = 0` entry and notes in `pc_port/config.cfg` (also
  embedded in the launcher as its default config).

## Credits and licenses

- Silent Hill PC Port by SlickAmogus and contributors — GPL-3.0 (port code). The
  decompilation remains the work of the silent-hill-decomp contributors.
- PsyCross (SlickAmogus fork), SDL2/SDL3 (zlib), rcheevos (MIT), OpenAL Soft (LGPL),
  libjpeg-turbo, librashader and other bundled components: license texts are in
  `Silent-Hill-PC/licenses/` and in the upstream repository.
- No game data is included. Silent Hill is © Konami. Use it only with a disc image you
  own. This project is not affiliated with or endorsed by Konami.
