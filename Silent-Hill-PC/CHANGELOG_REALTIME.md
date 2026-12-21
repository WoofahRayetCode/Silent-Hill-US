# Silent Hill PC Port - Realtime builds

Everything that has landed since the last official release, **beta-2026.11.25.2**, newest first. Each line is one change.

## 2026-12-19

- Alley wheelchair squeak: 6-unit range ([d05dc763b](https://github.com/SlickAmogus/sh1pc/commit/d05dc763b))
- Translate the newer quick menu and PC Options rows in every language ([3db51e1bd](https://github.com/SlickAmogus/sh1pc/commit/3db51e1bd))
- Arabic language pack ([afcd213b9](https://github.com/SlickAmogus/sh1pc/commit/afcd213b9))
- Launcher 2026.12.19.1: Far View, translated RT/fog rows, Portuguese (Brazil) ([6646d61d9](https://github.com/SlickAmogus/sh1pc/commit/6646d61d9))
- Fixes from the Rust conversion's findings ([4c8b20dab](https://github.com/SlickAmogus/sh1pc/commit/4c8b20dab))

## 2026-12-18

- Save screen: scroll with the wheel before keeping the selection in view ([45fe7622f](https://github.com/SlickAmogus/sh1pc/commit/45fe7622f))
- Button based sprinting on by default ([60cbc5ff3](https://github.com/SlickAmogus/sh1pc/commit/60cbc5ff3))
- Distance macros sum their squares in 64 bits ([61f4b123a](https://github.com/SlickAmogus/sh1pc/commit/61f4b123a))
- Volumetric fog: black-fog scenes count as night ([c5f2d3f46](https://github.com/SlickAmogus/sh1pc/commit/c5f2d3f46))
- Mouse wheel: count notches instead of edge-detecting the latch ([811d12118](https://github.com/SlickAmogus/sh1pc/commit/811d12118))
- Texture tool works on replaced textures ([dce2f48dd](https://github.com/SlickAmogus/sh1pc/commit/dce2f48dd))
- Port-drawn screen elements fade with the game's screen fades ([dc289d405](https://github.com/SlickAmogus/sh1pc/commit/dc289d405))
- PsyCross: coplanar reflection hits take the prim drawn last ([3e2180989](https://github.com/SlickAmogus/sh1pc/commit/3e2180989))
- Show 'Preparing ray tracing' only when the build or driver changed ([3139dc0c6](https://github.com/SlickAmogus/sh1pc/commit/3139dc0c6))
- Flashlight flare: use the original's own visibility test ([c877c815f](https://github.com/SlickAmogus/sh1pc/commit/c877c815f))

## 2026-12-17

- Resolution row shows the mode exclusive fullscreen actually got (#257) ([612902182](https://github.com/SlickAmogus/sh1pc/commit/612902182))
- Flashlight lens flare no longer paints through Harry ([f330c023f](https://github.com/SlickAmogus/sh1pc/commit/f330c023f))
- 2D snap folded into 2D Turn Speed (400% = snap) ([2e47930c4](https://github.com/SlickAmogus/sh1pc/commit/2e47930c4))
- 2D Turn Smoothing: the turn rate winds up and down ([d0e7a256e](https://github.com/SlickAmogus/sh1pc/commit/d0e7a256e))
- PsyCross: Native dithering uses whole-pixel square cells (#258) ([bad568ee0](https://github.com/SlickAmogus/sh1pc/commit/bad568ee0))
- 2D turn speed and Harry-parts-fog settings in the quick menu ([a4c6209e3](https://github.com/SlickAmogus/sh1pc/commit/a4c6209e3))
- Launcher simple view: Face Animations checkbox ([878699127](https://github.com/SlickAmogus/sh1pc/commit/878699127))
- Ammo counter (quick menu HUD, off by default); prev/next weapon commands ([7cc436e4b](https://github.com/SlickAmogus/sh1pc/commit/7cc436e4b))
- 2D controls: Harry eases into a new direction instead of snapping ([beb6c9573](https://github.com/SlickAmogus/sh1pc/commit/beb6c9573))
- Launcher: Fog dropdown and Vis checkbox replace the fog slider; RT Quality Normal is Medium ([af58fd50f](https://github.com/SlickAmogus/sh1pc/commit/af58fd50f))
- Launcher: Ray Tracing dropdown in the advanced view; External Console removed ([4f2e01bd3](https://github.com/SlickAmogus/sh1pc/commit/4f2e01bd3))
- PsyCross: dither 5-bit cut matches the console's integer maths (#231) ([959938307](https://github.com/SlickAmogus/sh1pc/commit/959938307))
- Launcher: save Native (PSX) dithering under the Native (PSX) resolution ([d56d8f4bd](https://github.com/SlickAmogus/sh1pc/commit/d56d8f4bd))
- Faces: mouth openings shaped per pixel, all nine characters regenerated ([d39f5e0ce](https://github.com/SlickAmogus/sh1pc/commit/d39f5e0ce))

## 2026-12-16

- Face tools: hand-painted mouth strips in tools/chara_face/mouths override the generated ones ([2975f80e2](https://github.com/SlickAmogus/sh1pc/commit/2975f80e2))
- Faces: teeth only across the middle of the mouth and shaded, none on 1-texel openings ([5da4236d0](https://github.com/SlickAmogus/sh1pc/commit/5da4236d0))
- Launcher: full-word minimap corners on the simple page, Portuguese (Brasil) ([c4b281930](https://github.com/SlickAmogus/sh1pc/commit/c4b281930))
- Light Glow (light_glow), facecycle, mouths keep the shadow under the lip ([830ba50c2](https://github.com/SlickAmogus/sh1pc/commit/830ba50c2))
- Launcher: Ko-fi link in the top right corner ([abc9e7ba4](https://github.com/SlickAmogus/sh1pc/commit/abc9e7ba4))

## 2026-12-15

- Launcher: restore AssemblyInfo encoding ([4ca430eb3](https://github.com/SlickAmogus/sh1pc/commit/4ca430eb3))
- Face animation: Vagrant Story style, on above Low Spec ([e5c8a11e2](https://github.com/SlickAmogus/sh1pc/commit/e5c8a11e2))
- Quick menu: L1/R1 turn pages in every camera ([8bdef0d45](https://github.com/SlickAmogus/sh1pc/commit/8bdef0d45))
- Launcher: Support on Ko-fi link (simple page corner and banner menu) ([7c10673d7](https://github.com/SlickAmogus/sh1pc/commit/7c10673d7))
- PsyCross: fog dither as the console's two passes (#243) ([25c7024fb](https://github.com/SlickAmogus/sh1pc/commit/25c7024fb))
- PsyCross: RT reflections filter the reflected texture ([adac360f7](https://github.com/SlickAmogus/sh1pc/commit/adac360f7))

## 2026-12-14

- Brightness: game colours back to the console's brightness*8+4 ([65dbe035b](https://github.com/SlickAmogus/sh1pc/commit/65dbe035b))
- Brightness levels match the console (issue #241) ([aeadf4c7c](https://github.com/SlickAmogus/sh1pc/commit/aeadf4c7c))
- PsyCross: far 3D objects keep the dither through fog (issue #243) ([dd557a28f](https://github.com/SlickAmogus/sh1pc/commit/dd557a28f))
- No saving during the opening (issue #250) ([af7578aea](https://github.com/SlickAmogus/sh1pc/commit/af7578aea))
- View: Cutscene H. Shift, a horizontal shift for cutscenes (issue #244) ([338e50fde](https://github.com/SlickAmogus/sh1pc/commit/338e50fde))
- Controls: stick_sensitivity (default 1.33) for the left stick ([df7234ff0](https://github.com/SlickAmogus/sh1pc/commit/df7234ff0))
- Game text stays readable under the CRT and other post-process looks ([42a3a1345](https://github.com/SlickAmogus/sh1pc/commit/42a3a1345))
- Volumetric fog on top of the game's fog: a quarter of its intensity ([b746213e7](https://github.com/SlickAmogus/sh1pc/commit/b746213e7))
- Quick menu: a row's name is re-drawn when the row under it changes ([3b951deeb](https://github.com/SlickAmogus/sh1pc/commit/3b951deeb))
- Culling off above Low Spec, and back off for players we turned it on for ([000d5f085](https://github.com/SlickAmogus/sh1pc/commit/000d5f085))

## 2026-12-13

- QoL mods: no first-start install prompt on Android, iOS and web ([156cb699e](https://github.com/SlickAmogus/sh1pc/commit/156cb699e))
- Volumetric fog: off in the final boss arena (map7_s03) ([60e2c7347](https://github.com/SlickAmogus/sh1pc/commit/60e2c7347))
- Map lights: no sun without PBR maps (keeps the lean shaders); console night/langcheck declare their calls ([30bdbac9f](https://github.com/SlickAmogus/sh1pc/commit/30bdbac9f))
- Classic controls: stick speed from the whole push again; forward axis alone only in demos ([e18064575](https://github.com/SlickAmogus/sh1pc/commit/e18064575))
- Classic controls: stick speed from the whole push again; forward axis alone only in demos ([f5c70ceba](https://github.com/SlickAmogus/sh1pc/commit/f5c70ceba))

## 2026-12-12

- Speaker layout from the Options menu applies at once on the software SPU ([d8769b2b4](https://github.com/SlickAmogus/sh1pc/commit/d8769b2b4))
- PsyCross: GLES highp VRAM decode (PR #25 by datamothra) ([9fcd5312b](https://github.com/SlickAmogus/sh1pc/commit/9fcd5312b))
- PsyCross: software SPU audit and audio enhancements (PRs #30 and #31 by keylimesoda) ([bb986738b](https://github.com/SlickAmogus/sh1pc/commit/bb986738b))
- Audio enhancements: spatial tuning keys, exclusive-mode FMV audio, vertical HRTF and tracked voices (PR #248 by keylimesoda) ([71303e360](https://github.com/SlickAmogus/sh1pc/commit/71303e360))
- Audio cleanup: audio_rate=auto negotiates, one XA player (PR #247 by keylimesoda) ([70bc155da](https://github.com/SlickAmogus/sh1pc/commit/70bc155da))
- PsyCross: software SPU audit and audio enhancements (PRs #30 and #31 by keylimesoda) ([91995ba0e](https://github.com/SlickAmogus/sh1pc/commit/91995ba0e))
- Audio enhancements: spatial tuning keys, exclusive-mode FMV audio, vertical HRTF and tracked voices (PR #248 by keylimesoda) ([3d7d789de](https://github.com/SlickAmogus/sh1pc/commit/3d7d789de))
- Audio cleanup: audio_rate=auto negotiates, one XA player (PR #247 by keylimesoda) ([4dee19545](https://github.com/SlickAmogus/sh1pc/commit/4dee19545))
- Console: pbrview shows the normal, occlusion, roughness, metal or height map ([62c0433be](https://github.com/SlickAmogus/sh1pc/commit/62c0433be))
- Console: night draws daylight areas with the night presets ([0090fa800](https://github.com/SlickAmogus/sh1pc/commit/0090fa800))
- PBR maps load as .dds and attach to .dds colour textures ([f2c58ecb3](https://github.com/SlickAmogus/sh1pc/commit/f2c58ecb3))

## 2026-12-11

- Map lights: lamps from gamedata/lights/<map>.txt and a daytime sun that shows normal maps ([0e3a5610f](https://github.com/SlickAmogus/sh1pc/commit/0e3a5610f))
- Post-process looks without librashader run as ported shaders ([6a1f3021b](https://github.com/SlickAmogus/sh1pc/commit/6a1f3021b))

## 2026-12-09

- Xbox: new players start on Normal, not Low Spec ([e44748a1d](https://github.com/SlickAmogus/sh1pc/commit/e44748a1d))
- Volumetric fog on the D3D11/Vulkan (ANGLE) renderers and the Xbox build ([1543ca579](https://github.com/SlickAmogus/sh1pc/commit/1543ca579))
- PsyCross: one PGXP shadow entry per vertex word (whole-town frames ~10% faster) ([0a50d7b90](https://github.com/SlickAmogus/sh1pc/commit/0a50d7b90))
- PsyCross: builds on macOS, Linux and GLES again ([31895714f](https://github.com/SlickAmogus/sh1pc/commit/31895714f))
- Volumetric fog: released (SH_VOLFOG on by default) ([fce3baff7](https://github.com/SlickAmogus/sh1pc/commit/fce3baff7))
- Presets: town to 160 m from High up; volumetric fog from Normal up ([2919c8bef](https://github.com/SlickAmogus/sh1pc/commit/2919c8bef))
- librashader for macOS and Linux ([cd83443fa](https://github.com/SlickAmogus/sh1pc/commit/cd83443fa))
- PC Options: Post Process row adjusts again ([9df1829ff](https://github.com/SlickAmogus/sh1pc/commit/9df1829ff))
- Post-process: VHS looks; CRT, VHS and Sharpen grouped in the quick menu ([94db0e895](https://github.com/SlickAmogus/sh1pc/commit/94db0e895))
- PsyCross: PC overlays drawn after the post-process look ([66c7a528b](https://github.com/SlickAmogus/sh1pc/commit/66c7a528b))
- librashader: ship the DLL from the repo ([427d4f3a9](https://github.com/SlickAmogus/sh1pc/commit/427d4f3a9))
- Post-process: RetroArch shader preset looks (librashader) ([a55f4cb8a](https://github.com/SlickAmogus/sh1pc/commit/a55f4cb8a))
- Volumetric fog at night follows the game's flashlight rooms; fog rows in simple mode ([a6aaf5ee2](https://github.com/SlickAmogus/sh1pc/commit/a6aaf5ee2))
- PsyCross: drop a stopped ray-traced effect's last image ([80095fc27](https://github.com/SlickAmogus/sh1pc/commit/80095fc27))

## 2026-12-08

- Lit interiors: volumetric fog replaces the game's fog without World Visibility ([fae1b157d](https://github.com/SlickAmogus/sh1pc/commit/fae1b157d))
- World Visibility range: Off, 80 to 320 m, Full ([fa4d5abd1](https://github.com/SlickAmogus/sh1pc/commit/fa4d5abd1))
- Volumetric fog replaces the game's fog only with World Visibility on ([6ecc28917](https://github.com/SlickAmogus/sh1pc/commit/6ecc28917))
- World Visibility gates the whole town in every mode ([d70cf86d7](https://github.com/SlickAmogus/sh1pc/commit/d70cf86d7))
- PsyCross: Harry no longer goes black under his own flashlight ([01cb84df7](https://github.com/SlickAmogus/sh1pc/commit/01cb84df7))

## 2026-12-07

- PsyCross: dark reflections in the water show again ([5e44c39c2](https://github.com/SlickAmogus/sh1pc/commit/5e44c39c2))
- PsyCross: dark reflections in the water show again ([51465a298](https://github.com/SlickAmogus/sh1pc/commit/51465a298))

## 2026-12-06

- Volumetric fog by light: replaces the game's fog in lit places, its own night intensity in dark ones; no room ghost ([3eb4ad25b](https://github.com/SlickAmogus/sh1pc/commit/3eb4ad25b))
- World Visibility with the volumetric fog at any fog strength; Ultra keeps fog 1.0 ([dc02c0ef4](https://github.com/SlickAmogus/sh1pc/commit/dc02c0ef4))
- Retail rules in normal play: tank run speed, fire during the raise, melee at retail's rate, event clock ([b967db143](https://github.com/SlickAmogus/sh1pc/commit/b967db143))
- Ray tracing costs nothing on daylight streets where it shows nothing ([fbfafb577](https://github.com/SlickAmogus/sh1pc/commit/fbfafb577))
- Volumetric fog: PsyCross pointer (beam cone fixed, bounce light in the fog); docs ([ee627f442](https://github.com/SlickAmogus/sh1pc/commit/ee627f442))
- Volumetric fog: flat dusty haze, separate Indoors and Night settings, stands in for the fog with the whole town drawn ([12cdba6b9](https://github.com/SlickAmogus/sh1pc/commit/12cdba6b9))
- Volumetric fog: drawn as a pass over the world, visible by day, beam and bodies show ([5eb98d473](https://github.com/SlickAmogus/sh1pc/commit/5eb98d473))
- Volumetric fog: visible ground mist on dark maps; clearing fits each body ([d32d3d1f8](https://github.com/SlickAmogus/sh1pc/commit/d32d3d1f8))
- Hold the volumetric fog back from release builds ([747978d1c](https://github.com/SlickAmogus/sh1pc/commit/747978d1c))

## 2026-12-05

- PsyCross: GLES gives the fog tail's samplers their own units ([d2f22f5b9](https://github.com/SlickAmogus/sh1pc/commit/d2f22f5b9))
- Fog strength default 1.00 (DuckStation match, #223) with a config migration; dither fix for black areas (#231) ([2312911af](https://github.com/SlickAmogus/sh1pc/commit/2312911af))
- Built-in materials setting is on/off and wins over texture packs; cutscene letterbox switch ([f9504e05b](https://github.com/SlickAmogus/sh1pc/commit/f9504e05b))
- Volumetric fog: the match's flame glows in the mist ([a67c07c48](https://github.com/SlickAmogus/sh1pc/commit/a67c07c48))

## 2026-12-04

- Volumetric fog (stage 2): beam shafts, mist on the real floor, classic flashlight beam ([b12e23600](https://github.com/SlickAmogus/sh1pc/commit/b12e23600))
- Volumetric fog (stage 1): moving mist that characters push aside, in the quick menu and the High presets ([dcad6837d](https://github.com/SlickAmogus/sh1pc/commit/dcad6837d))
- Ray tracing settings in PC Options and the quick menu, under one switch ([fb94a7ddc](https://github.com/SlickAmogus/sh1pc/commit/fb94a7ddc))
- Creeper, Groaner, Hanged Scratcher, Larval Stalker tables keep disc layout ([ceafedacf](https://github.com/SlickAmogus/sh1pc/commit/ceafedacf))
- Romper collision table is whole; Dahlia and Kaufmann animate per map ([c10ccb605](https://github.com/SlickAmogus/sh1pc/commit/c10ccb605))
- Grey Children use their own map's body data; hits push as retail does ([0bc2908bd](https://github.com/SlickAmogus/sh1pc/commit/0bc2908bd))
- Attract demos are shown at the display's frame rate ([857a259cb](https://github.com/SlickAmogus/sh1pc/commit/857a259cb))
- Flying Air Screamers collide with Harry; attract demo 0 matches PSX ([7c7319ee3](https://github.com/SlickAmogus/sh1pc/commit/7c7319ee3))
- Attract demos run the retail rules where the port changed them ([290eb07b2](https://github.com/SlickAmogus/sh1pc/commit/290eb07b2))
- Sine, cosine, SquareRoot12 and the rotation matrices compute what retail computes ([fdbc4249a](https://github.com/SlickAmogus/sh1pc/commit/fdbc4249a))
- Attract demos play the same way every time ([2c1feb26d](https://github.com/SlickAmogus/sh1pc/commit/2c1feb26d))

## 2026-12-03

- The repository is now SlickAmogus/sh1pc ([8e419f9f0](https://github.com/SlickAmogus/sh1pc/commit/8e419f9f0))
- Hospital floor tiles reflect a little less (0.45 to 0.32) ([e36144fb9](https://github.com/SlickAmogus/sh1pc/commit/e36144fb9))
- Built-in font: a letter leaves the cell's last column to its shadow ([4572acefc](https://github.com/SlickAmogus/sh1pc/commit/4572acefc))
- Ray tracing presets and console command are named RT, not RTX ([f75164ab1](https://github.com/SlickAmogus/sh1pc/commit/f75164ab1))
- Texture tool: a VRAM texture's composite takes its palettes from the models in memory ([12af856bc](https://github.com/SlickAmogus/sh1pc/commit/12af856bc))
- Texture tool saves VRAM-loaded textures under their file's name ([2658371d7](https://github.com/SlickAmogus/sh1pc/commit/2658371d7))
- Revert the one-composite work: back to pieces and second-colour piece files ([58353c0d8](https://github.com/SlickAmogus/sh1pc/commit/58353c0d8))
- Launcher writes one composite per texture; docs for the composite workflow ([1cb050825](https://github.com/SlickAmogus/sh1pc/commit/1cb050825))
- Texture tool shows and saves the composite, nothing else ([b8159955e](https://github.com/SlickAmogus/sh1pc/commit/b8159955e))
- One composite draws an object's other palettes ([d45ff5044](https://github.com/SlickAmogus/sh1pc/commit/d45ff5044))

## 2026-12-02

- Docs: objects in a second colour are piece files ([019f97e8d](https://github.com/SlickAmogus/sh1pc/commit/019f97e8d))
- Second colours are per piece, not per page ([7f306466b](https://github.com/SlickAmogus/sh1pc/commit/7f306466b))
- Docs: extra colour files of a composite ([e54fab13d](https://github.com/SlickAmogus/sh1pc/commit/e54fab13d))
- Composites: a picture per extra colour where one image cannot hold them ([b1f38f60b](https://github.com/SlickAmogus/sh1pc/commit/b1f38f60b))
- Docs: texture and materials guide ([c83943a58](https://github.com/SlickAmogus/sh1pc/commit/c83943a58))
- A loose replacement of a whole texture comes before the port's own pieces; texture and materials guide ([e9ea9f0d3](https://github.com/SlickAmogus/sh1pc/commit/e9ea9f0d3))
- Docs: pieces follow the game's objects ([c2caf5378](https://github.com/SlickAmogus/sh1pc/commit/c2caf5378))
- Launcher: pieces are cut by the game's objects (one mesh, one piece), as the texture tool cuts them ([f245ebddb](https://github.com/SlickAmogus/sh1pc/commit/f245ebddb))
- Texture pieces follow the game's objects: a mesh that is one object is one piece ([dd5c146c5](https://github.com/SlickAmogus/sh1pc/commit/dd5c146c5))
- Lights in lit rooms are an option, off by default (daytime_flashlight, console daytimelight) ([5ec7ba39f](https://github.com/SlickAmogus/sh1pc/commit/5ec7ba39f))
- Flashlight and match in rooms the game lights itself; no match in the opening ([12e248f87](https://github.com/SlickAmogus/sh1pc/commit/12e248f87))
- Packaging: builds no longer carry config.cfg ([eca9dfd4f](https://github.com/SlickAmogus/sh1pc/commit/eca9dfd4f))
- Config: the game writes config.cfg when there is none ([fe1764938](https://github.com/SlickAmogus/sh1pc/commit/fe1764938))
- RecompLauncher: setup file in every build, and --game to take the disc from anywhere ([f7440a2e0](https://github.com/SlickAmogus/sh1pc/commit/f7440a2e0))
- Match: goes out for doors, map loads, movies, save points, scenes and a new or loaded game ([5b53ee397](https://github.com/SlickAmogus/sh1pc/commit/5b53ee397))
- Docs: the included hi-res textures ([3c8ec2d3b](https://github.com/SlickAmogus/sh1pc/commit/3c8ec2d3b))
- Included hi-res textures: a packed set the game loads by itself ([c98ffd873](https://github.com/SlickAmogus/sh1pc/commit/c98ffd873))

## 2026-12-01

- HD Font: an option, live switching, and a one-time question for mod users ([bf2953de9](https://github.com/SlickAmogus/sh1pc/commit/bf2953de9))
- Built-in text font: Tinos Regular, matched to the hi-res redraw of the atlas ([52ff24664](https://github.com/SlickAmogus/sh1pc/commit/52ff24664))
- Built-in text font: draw the game's letters from Tinos Bold ([305fffd94](https://github.com/SlickAmogus/sh1pc/commit/305fffd94))
- russian.ttf: press only the tail of deep letters ([817b92ba1](https://github.com/SlickAmogus/sh1pc/commit/817b92ba1))
- rt_materials: drop the reception door glass ([580c424b5](https://github.com/SlickAmogus/sh1pc/commit/580c424b5))
- Russian: draw the Cyrillic font from gamedata/font/russian.ttf ([93d0d6e96](https://github.com/SlickAmogus/sh1pc/commit/93d0d6e96))
- PBR: plain roughness (_r.png) and metal (_m.png) maps ([3196bfd66](https://github.com/SlickAmogus/sh1pc/commit/3196bfd66))
- Ray tracing: reflections show piece replacements ([9c3803104](https://github.com/SlickAmogus/sh1pc/commit/9c3803104))
- PBR: height maps (_h.png) give parallax occlusion ([f5870c3c8](https://github.com/SlickAmogus/sh1pc/commit/f5870c3c8))
- Extract dialog cuts textures into their pictures; pieces documented ([3e93d0da2](https://github.com/SlickAmogus/sh1pc/commit/3e93d0da2))
- Piece replacements: replace one picture of a texture page, with its own maps ([e8e7ea473](https://github.com/SlickAmogus/sh1pc/commit/e8e7ea473))
- Texture tool: the free camera panel keeps its own row count ([452f94589](https://github.com/SlickAmogus/sh1pc/commit/452f94589))
- Texture tool: U also saves the composite (NAME_reference.png) ([d4ed07540](https://github.com/SlickAmogus/sh1pc/commit/d4ed07540))
- Texture tool: the location marker, with keys to save, copy, paste and compare ([98e44675a](https://github.com/SlickAmogus/sh1pc/commit/98e44675a))

## 2026-11-30

- Hospital reception: the glazed door reflects ([9d944421d](https://github.com/SlickAmogus/sh1pc/commit/9d944421d))
- Hospital ground-floor tiles reflect; PsyCross: AO no longer darkens wall boards ([e7cac0c94](https://github.com/SlickAmogus/sh1pc/commit/e7cac0c94))
- Ray tracing: no view culling while an effect runs; hospital floor tiles reflect ([9cef2dd5a](https://github.com/SlickAmogus/sh1pc/commit/9cef2dd5a))
- Full town rendering: distant signs and props no longer draw dark and unfogged ([1d6cb874a](https://github.com/SlickAmogus/sh1pc/commit/1d6cb874a))
- Full town rendering: distant signs and props no longer draw dark and unfogged ([39998386b](https://github.com/SlickAmogus/sh1pc/commit/39998386b))
- Ray-traced reflections follow PBR maps (PsyCross pointer, modding guide) ([746e01265](https://github.com/SlickAmogus/sh1pc/commit/746e01265))
- Credits: T-ReXx listed by name, Matej Balaskovic ([4dfcc47f8](https://github.com/SlickAmogus/sh1pc/commit/4dfcc47f8))
- PBR maps for loose replacement textures ([526aa64a0](https://github.com/SlickAmogus/sh1pc/commit/526aa64a0))
- Launcher: a window size the player chose is kept by presets and the Windowed box ([ab71c4ab7](https://github.com/SlickAmogus/sh1pc/commit/ab71c4ab7))
- FMV docs: ffmpeg 6/7/8 accepted, per-platform install steps ([ab4d0a123](https://github.com/SlickAmogus/sh1pc/commit/ab4d0a123))
- FMV docs: ffmpeg 6/7/8 accepted, per-platform install steps ([31f22996c](https://github.com/SlickAmogus/sh1pc/commit/31f22996c))

## 2026-11-29

- PsyCross: RT bounce light keeps up with the flashlight ([c42eed19f](https://github.com/SlickAmogus/sh1pc/commit/c42eed19f))
- RT: bounce light strength defaults to 5; capped reflections, railing ghost ([818c533ba](https://github.com/SlickAmogus/sh1pc/commit/818c533ba))
- PsyCross: RT bounce light no longer trails behind the beam ([e6290d085](https://github.com/SlickAmogus/sh1pc/commit/e6290d085))
- RT: bounce light strength goes up to 10 ([bda3aa8d7](https://github.com/SlickAmogus/sh1pc/commit/bda3aa8d7))
- RT: bounce light in RTX High (2 rays) and Ultra (4 rays); rtgi + / rtgi - step its strength ([69f941412](https://github.com/SlickAmogus/sh1pc/commit/69f941412))
- RT: rt_gi, rt_gi_strength, rt_gi_samples and the rtgi console command ([3632cf5b9](https://github.com/SlickAmogus/sh1pc/commit/3632cf5b9))
- PsyCross: frame-count guided RT blur ([7623d5dec](https://github.com/SlickAmogus/sh1pc/commit/7623d5dec))
- RT: rt_denoise setting and rtdenoise console command for frame blending ([ffbea8978](https://github.com/SlickAmogus/sh1pc/commit/ffbea8978))
- PsyCross: the match flame shows in the sewer water at an angle, with its glow ([f473e4259](https://github.com/SlickAmogus/sh1pc/commit/f473e4259))
- RT reflections: the match flame shows in the sewer water ([cdcd28363](https://github.com/SlickAmogus/sh1pc/commit/cdcd28363))
- RT materials: NAME/row and NAME/row@u0,v0,u1,v1 narrow a line to one picture of a texture file ([4f8799b72](https://github.com/SlickAmogus/sh1pc/commit/4f8799b72))
- PsyCross: RT mirrored surfaces lit only on the lamp's side ([c4f39aab3](https://github.com/SlickAmogus/sh1pc/commit/c4f39aab3))
- rt_materials: listed surfaces gleam in the light; pool texture names as listed first; DRU05F 0.4 0.66 ([554fb2656](https://github.com/SlickAmogus/sh1pc/commit/554fb2656))
- Ray tracing: skinned characters take part in shadows and occlusion; pool textures are named and reflect by their disc palette; DRU05F reflects faintly ([a428d3858](https://github.com/SlickAmogus/sh1pc/commit/a428d3858))
- Ray tracing: nothing behind a character shows through it as its shadow (meshes outside the receiver pass, painter order in it) ([3bb5fef7c](https://github.com/SlickAmogus/sh1pc/commit/3bb5fef7c))
- Match: the arm eases up and down instead of jumping; console rtx toggles all ray tracing for a before-and-after ([367e34892](https://github.com/SlickAmogus/sh1pc/commit/367e34892))
- PsyCross: no occlusion read from a reflection (floor under water), no white seams in water ([6a2569c29](https://github.com/SlickAmogus/sh1pc/commit/6a2569c29))

## 2026-11-28

- Ray-traced ambient occlusion, half-size tracing, and the RTX Normal and RTX High presets ([b145121b7](https://github.com/SlickAmogus/sh1pc/commit/b145121b7))
- PsyCross: water reflects at one strength across its triangles ([5a45da183](https://github.com/SlickAmogus/sh1pc/commit/5a45da183))
- PsyCross: water reflection no longer breaks along its triangles ([89a7a2582](https://github.com/SlickAmogus/sh1pc/commit/89a7a2582))
- PsyCross: water reflections ripple by the game's wave tile, without seams ([8995aa6ba](https://github.com/SlickAmogus/sh1pc/commit/8995aa6ba))

## 2026-11-27

- Location marker names pool textures instead of calling them untextured, and shows them in its panel ([78c7b3dc9](https://github.com/SlickAmogus/sh1pc/commit/78c7b3dc9))
- Location marker: a panel in the top right shows the picked texture, its name and the mark's details ([7c241ded7](https://github.com/SlickAmogus/sh1pc/commit/7c241ded7))
- Water reflections add to the water's own surface; a Hanged Scratcher knocked over undying ground keeps 1 health instead of 0 ([8c9b312a5](https://github.com/SlickAmogus/sh1pc/commit/8c9b312a5))
- PsyCross: water no longer takes the receiver pixels of what stands over it ([c6150f0a2](https://github.com/SlickAmogus/sh1pc/commit/c6150f0a2))
- PsyCross: additive prims cast no ray-traced shadow ([d6924f1fa](https://github.com/SlickAmogus/sh1pc/commit/d6924f1fa))
- Ray tracing follows PGXP; the lamp is placed for mirrors under the classic flashlight too ([5b1424825](https://github.com/SlickAmogus/sh1pc/commit/5b1424825))
- Water reflections show through the pattern again; the flashlight follows a released tap after a quarter second ([6ac817cbf](https://github.com/SlickAmogus/sh1pc/commit/6ac817cbf))
- Match: the flashlight waits half a second for a second tap; the strike sound is read from the alley's bank on the disc ([98e0249d3](https://github.com/SlickAmogus/sh1pc/commit/98e0249d3))
- Flame light on skinned characters by their own normals; a positional loop its caller released only fades (alley wheelchair) ([7332b3942](https://github.com/SlickAmogus/sh1pc/commit/7332b3942))
- Skinned characters: grounded by their feet; wind in pairs, with ripple, lift and droop ([4e1df28b9](https://github.com/SlickAmogus/sh1pc/commit/4e1df28b9))
- Wind on cloth: calmer indoors, and a strength per character ([6b345ac8b](https://github.com/SlickAmogus/sh1pc/commit/6b345ac8b))
- The alley's match as a light the player can take out: double tap the flashlight button with no weapon equipped ([65c1a8692](https://github.com/SlickAmogus/sh1pc/commit/65c1a8692))
- Launcher 2026.11.27.7: culling on in every preset ([d6cdc1e1c](https://github.com/SlickAmogus/sh1pc/commit/d6cdc1e1c))
- Culling on by default and in every preset ([f768ac290](https://github.com/SlickAmogus/sh1pc/commit/f768ac290))
- Full town rendering: no hole in the near town with culling on ([696286e36](https://github.com/SlickAmogus/sh1pc/commit/696286e36))
- Texture pool array: native pool rows batch with VRAM in one texture array ([fd904ba8d](https://github.com/SlickAmogus/sh1pc/commit/fd904ba8d))
- PsyCross: distant world draws correctly with the texture pool array ([333bb3580](https://github.com/SlickAmogus/sh1pc/commit/333bb3580))
- Skinned replacement characters reflect in ray-traced mirrors ([c56a133f4](https://github.com/SlickAmogus/sh1pc/commit/c56a133f4))
- Sewer water: softer, murkier reflections that cover the whole surface (PsyCross) ([adb4d4412](https://github.com/SlickAmogus/sh1pc/commit/adb4d4412))
- PsyCross: reflections on water are a true image, not a negative ([19f1ca3dd](https://github.com/SlickAmogus/sh1pc/commit/19f1ca3dd))
- Launcher: a window size the player chose is kept by presets and the Windowed box ([3ca3d9d02](https://github.com/SlickAmogus/sh1pc/commit/3ca3d9d02))
- Texture pool array: native pool rows batch with VRAM in one texture array ([cbd779b73](https://github.com/SlickAmogus/sh1pc/commit/cbd779b73))
- Skinned characters: grounded by their feet; wind in pairs, with ripple, lift and droop ([fff4b1112](https://github.com/SlickAmogus/sh1pc/commit/fff4b1112))
- PGXP Affects Snow: config key pgxp_snow, console pgxpsnow, quick menu row ([76e5a5361](https://github.com/SlickAmogus/sh1pc/commit/76e5a5361))
- PGXP Affects Snow: config key pgxp_snow, console pgxpsnow, quick menu row ([7d77342b6](https://github.com/SlickAmogus/sh1pc/commit/7d77342b6))
- Launcher 2026.11.27.4: its preset table sets culling ([f662b2301](https://github.com/SlickAmogus/sh1pc/commit/f662b2301))
- Larval Stalkers fade away again under per-pixel lighting ([c524b829c](https://github.com/SlickAmogus/sh1pc/commit/c524b829c))
- Options: the Quality row has a label for RTX Ultra ([e238139e9](https://github.com/SlickAmogus/sh1pc/commit/e238139e9))
- Presets: culling on for Original, Low Spec and Normal ([99eab6242](https://github.com/SlickAmogus/sh1pc/commit/99eab6242))
- The alley match is a per-pixel flame light; sewer water reflects strongly and ripples ([be8e100bc](https://github.com/SlickAmogus/sh1pc/commit/be8e100bc))
- Movement: a full stick push sprints again on pads that stop short of the rim ([bf58a0107](https://github.com/SlickAmogus/sh1pc/commit/bf58a0107))
- Wind on cloth: calmer indoors, and a strength per character ([fd7c85577](https://github.com/SlickAmogus/sh1pc/commit/fd7c85577))
- Launcher: the simple view is shorter and shrinks to fit a small screen ([470ac389d](https://github.com/SlickAmogus/sh1pc/commit/470ac389d))
- Quick menu fixes from uwp-port, and the PGXP batching fix in PsyCross ([bc9622331](https://github.com/SlickAmogus/sh1pc/commit/bc9622331))
- Movement: a light stick push slow-walks again in the alternate cameras ([ae0d79900](https://github.com/SlickAmogus/sh1pc/commit/ae0d79900))
- Launcher: the simple view is shorter, shrinks to fit a small screen, and RTX Ultra can be picked ([b351bde75](https://github.com/SlickAmogus/sh1pc/commit/b351bde75))
- Enhanced: RTX Ultra preset, and the ray tracer prepared at start-up ([b776befb5](https://github.com/SlickAmogus/sh1pc/commit/b776befb5))
- Quick menu fixes from uwp-port, and the PGXP batching fix in PsyCross ([af7238d56](https://github.com/SlickAmogus/sh1pc/commit/af7238d56))
- Movement: a light stick push walks at the normal pace ([370f9438a](https://github.com/SlickAmogus/sh1pc/commit/370f9438a))

## 2026-11-26

- Reflections show pool textures in full, take a roughness, and can name any palette ([76b83b30b](https://github.com/SlickAmogus/sh1pc/commit/76b83b30b))
- Presets: lighting per preset, and Low Spec without PGXP ([41e89f626](https://github.com/SlickAmogus/sh1pc/commit/41e89f626))
- Ray-traced reflections (rt_reflections) and the location marker ([ec3de5a18](https://github.com/SlickAmogus/sh1pc/commit/ec3de5a18))
- Ray-traced flashlight shadows: rt_shadows config key and rtshadows console command ([bcd9f2a0f](https://github.com/SlickAmogus/sh1pc/commit/bcd9f2a0f))
- Skinned characters: loose cloth blows in the wind ("wind" shape key) ([caed7e2e1](https://github.com/SlickAmogus/sh1pc/commit/caed7e2e1))

## 2026-11-25

- Window Mode in simple mode's Options page and in the quick menu ([6dccd930e](https://github.com/SlickAmogus/sh1pc/commit/6dccd930e))
- QoL mods list: the restart line says what the restart is for ([f3cc1a55b](https://github.com/SlickAmogus/sh1pc/commit/f3cc1a55b))
- Set Up QoL Mods in PC Options: install and remove the Essential QoL mods in game ([2d8b63691](https://github.com/SlickAmogus/sh1pc/commit/2d8b63691))
- Escape can be bound; Delete cancels a key capture ([4c3632819](https://github.com/SlickAmogus/sh1pc/commit/4c3632819))
- Options: Next Page and Prev Page keep the cursor on that row ([b580febb7](https://github.com/SlickAmogus/sh1pc/commit/b580febb7))
- Launcher: drop the unused config_simple.cfg path ([b3f653bdb](https://github.com/SlickAmogus/sh1pc/commit/b3f653bdb))
