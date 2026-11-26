# Session Work Summary — SantientPHP 2D Game Framework & Studio (`v1.0.0`)

**Dates:** 2026-11-26 to 2026-11-27  
**Compiler:** `sphc 0.2.2` (`C:\Users\waula\OneDrive\Desktop\santientphp\build\bin\sphc.exe`)

This document summarizes the complete architecture build-out from `v0.1.0` through stable `v1.0.0` (Phases 1–12), as well as the post-release live runtime, rendering, UI text, and gameplay fixes verified across all games and SantientPHP Game Studio.

---

## Part 1: Architecture & Framework Evolution (Phases 1–12)

1. **Phases 1–4 (`v0.2.0` – `v0.3.1`) — Core Separation, Scene/ECS, Rendering & Physics**
   - Separated reusable engine subsystems into `framework/` while preserving the playable Bigfoot game under `games/bigfoot/` and eliminating `src/`.
   - Implemented core utilities (`framework/core/`: `runtime_ffi.sph`, `error.sph`, `fmt.sph` `SpFmtBuf`, `log.sph`, `config.sph`, `engine.sph`), math + `f32x4` SIMD parity (`framework/math/`), and Win32 platform wrappers (`framework/platform/`: `SpWindow`, `SpClock`, `SpRawInput`).
   - Implemented `framework/scene/` (`SpObjectTable`, sparse-set + archetype `SpEcsWorld`, `SpEventBus`, `SpSceneManager`, `.spscene` IO), unified rendering (`framework/gfx/`: `SpRenderBackend`, `SpCanvasBackend`, `SpGlBackend`, `SpSpriteBatch`, `SpCamera2D`, `SpLighting`, `SpPostFx`, `SpTextureManager`, `SpShaderManager`), and 2D physics (`framework/physics/`: `SpPhysicsWorld`, shapes, `SpSpatialHash`, narrowphase, CCD, triggers, raycasts, sequential-impulse joints).
2. **Phase 5 (`v0.4.0`) — Asset & Resource Management (`framework/assets/`)**
   - Added null-byte-safe `SpByteBuf` / `SpByteReader`, pure-SPH **BMP**, **TGA**, **PNG** (with zlib/DEFLATE inflater), and **WAV** decoders, `SpBitmapFont`, and `SpAssetManager` reference-counted asset loading/hot-reload.
3. **Phase 6 (`v0.4.1`) — Animation, Audio & Input**
   - Built `SpAnimController` and `SpSkeleton2D` (`framework/anim/`), lock-free WinMM 44.1 kHz PCM `SpAudioMixer` (`framework/audio/mixer.sph`), and remappable keyboard/XInput `SpInputSystem` (`framework/input/`).
4. **Phase 7 (`v0.5.0`) — Gameplay Systems (`framework/gameplay/`)**
   - Implemented SIMD `SpParticlePool`, chunked multi-layer `SpTilemap`, `SpPrefabRegistry`, FSM / Behavior Tree / Utility / Steering AI (`ai.sph`), A* `SpNavGrid` (`nav.sph`), and atomic versioned `SpSaveDoc` (`save.sph`).
5. **Phase 8 (`v0.5.1`) — User Interface Framework (`framework/ui/`)**
   - Built screen-space `SpUiContext` with generational `SpUiId` handles, 9-point + stretch anchors, `HBox`/`VBox`/`Grid` layouts, DPI scaling, mouse hit-testing, focus navigation, bubbling click/change events, `Slider`/`Checkbox`/`Dropdown`/`ScrollContainer`/`TextInput`, and eased tween animations.
6. **Phase 9 (`v0.6.0`) — SantientPHP Game Studio (`studio/`)**
   - Built standalone `studio.exe` integrating Project Manager (`project_mgr.sph`), Scene Editor & Gizmos (`scene_editor.sph`), Undo/Redo stack (`undo_redo.sph`), Inspector (`inspector.sph`), Asset Browser (`asset_browser.sph`), Tile/Anim Editors (`tile_anim_editor.sph`), and Playtest Debugger (`playtest.sph`).
7. **Phase 10 (`v0.7.0`) — Performance, Stability & Production Readiness**
   - Added `SpFrameArena` / `SpBlockPool` (`framework/core/mem.sph`), `jobs.sph`, `profiler.sph`, `crash.sph`, and 10,000-frame zero-leak soak test (`tests/framework/test_perf_soak.sph`).
8. **Phase 11 (`v0.8.0`) — Independent Game Validation (`games/`)**
   - Built and validated 4 independent games against the public framework API (`framework/framework.sph`):
     - **Bigfoot Platformer** (`games/bigfoot/`)
     - **Top-Down RPG** (`games/topdown_rpg/`)
     - **Arcade Space Shooter** (`games/space_shooter/`)
     - **Grid Puzzle Game** (`games/puzzle_game/`)
9. **Phase 12 (`v1.0.0`) — Documentation, Packaging & Release**
   - Generated API docs via `sphc doc` (`docs/api/framework_api.md`, `docs/api/framework_api.html`).
   - Added `ARCHITECTURE_MANUAL.md`, `COMPILER_CONSTRAINTS.md`, `STUDIO_MANUAL.md`, `TUTORIALS.md`, `API_FREEZE_v1.0.0.md`, and `scripts/package.ps1`; bumped project manifests to `1.0.0`.

---

## Part 2: Live Runtime, Rendering, UI & Gameplay Fixes

After `v1.0.0` packaging, launching the executables directly revealed several runtime and compiler-codegen issues in `-O0` Win64 GUI builds. Visual inspection via `PrintWindow` identified each root cause and verified every fix below.

### 1. Framework Fixes
- **`SpFmtBuf` Character Truncation (`framework/core/fmt.sph`)**: Replaced `*u8` pointer loads/stores in `sp_fmt_create`, `sp_fmt_reset`, `sp_fmt_get_u8`, and `sp_fmt_push_byte` with byte-exact `sp_byte_get` / `sp_byte_set` so HUD text renders full strings rather than only trailing characters.
- **WGL / GDI Conflict (`framework/core/engine.sph`)**: Removed the speculative `sp_gl_create(win.hwnd, ...)` call under `sp_renderer_auto()` so `SoftwareCanvas` GDI `StretchBlt` does not collide with `SetPixelFormat`.
- **UI Widget Text Rendering & ABI Fix (`framework/ui/ui_render.sph`)**:
  - Initially, widgets (`Panel`, `Button`, `Label`, etc.) did not draw `text_buf` captions, leaving blank rectangles.
  - A first helper taking 7 parameters (`backend: SpRenderBackend, ...`) triggered `sphc v0.2.2` Win64 ABI argument corruption on multi-word interface + float/pointer parameters, hanging `test_ui`, `test_studio`, `test_games_validation`, `puzzle_game.exe`, and `studio.exe`.
  - Refactored text drawing into `sp_ui_draw_node_text(ctx: *SpUiContext, backend: SpRenderBackend)` using `(*ctx).render_node_idx1` and `sp_font_glyph_row` + `backend.draw_quad` with strictly 2 parameters, restoring full text rendering on buttons, panels, banners, and labels with zero hangs.

### 2. Game & Studio Fixes
- **Bigfoot Platformer (`games/bigfoot/` -> `bin/game.exe`)**:
  - `entities.sph` & `platformer.sph`: Fixed Frame-1 `GAME OVER` (`health == 0`) caused by `p.anim = ...` struct assignment overwriting adjacent fields under `-O0` by moving `anim: SpAnimState` to the end of `BfEntity` with trailing `guard_pad: i64` and updating `anim` scalar fields directly in `bf_update_player_physics`.
  - `assets.sph`: Stored colors into local variables via `bf_set_px` before passing to `sp_texture_set_pixel` (avoiding `-O0` 4th-argument clobbering), making coins, slimes, hearts, and springs visible.
  - `main.sph`: Updated window title to `"SantientPHP Engine - Bigfoot Platformer v1.0.0"`.
- **Top-Down RPG (`games/topdown_rpg/` -> `bin/topdown_rpg.exe`)**:
  - `rpg_core.sph` & `main.sph`: Expanded tilemap and `SpNavGrid` to `20x15` to fill the `640x480` window, added visible `"ELDER"` NPC, right-side portal, `[Space]` melee attack (`sp_rpg_attack`), Arrow keys alongside `WASD`, top HUD/quest status + bottom control legend, `SpRawInput` polling, and removed duplicate `sp_canvas_present`.
- **Arcade Space Shooter (`games/space_shooter/` -> `bin/space_shooter.exe`)**:
  - `shooter_core.sph` & `main.sph`: Added background starfield, active particle rendering (`(*pp).capacity`), winged ship graphics, `lives` (`3`) + green HUD life pips, automatic next-wave respawning, `GAME OVER` banner, Arrow + `A/D` movement, continuous held-`[Space]` fire, and `[R]` restart (`sp_shooter_reset`).
- **Grid Puzzle Game (`games/puzzle_game/` -> `bin/puzzle_game.exe`)**:
  - `puzzle_core.sph` & `main.sph`: Preserved Level 0 layout for automated tests while adding visible top instruction panel, Arrow keys + `WASD`, bottom control legend, `"LEVEL CLEAR!"` banner, `[R]` level reset, and `[N]`/`[Enter]` level switching.
- **SantientPHP Game Studio (`studio/` -> `bin/studio.exe`)**:
  - `studio_app.sph` & `main.sph`: Added labeled `PLAY`/`PAUSE`/`STEP`/`UNDO`/`REDO`/`SAVE` toolbar buttons wired to `sp_studio_app_handle_input` and `sp_studio_app_update`, `HIERARCHY` / `INSPECTOR` / `ASSET BROWSER` panel labels, a `32px` center viewport grid with origin crosshairs, selected Player entity box, and X/Y translate gizmos; updated title to `"SantientPHP Game Studio v1.0.0"` and removed duplicate `sp_canvas_present`.

---

## Part 3: Final Verification Summary

| Check / Deliverable | Result | Details |
| :--- | :--- | :--- |
| Live Window Captures (`PrintWindow`) | Passed | All 5 GUIs (`game.exe`, `topdown_rpg.exe`, `space_shooter.exe`, `puzzle_game.exe`, `studio.exe`) visually verified non-black with sprites, grids, gizmos, HUDs, and labeled UI widgets |
| `.\build.ps1 -CheckOnly` | Passed | Semantic check clean on `games/bigfoot/main.sph` |
| `.\build.ps1 -Test` (`scripts/run_tests.ps1`) | **16 passed, 0 failed** | All 16 test suites (`test_math` through `test_games_validation`) passed with **zero heap leaks** |
| `.\scripts\package.ps1 -PackageAll -OptLevel -O0 -SmokeTest` | Passed (5/5) | Rebuilt & MZ/PE-verified: `bigfoot.exe` (1,152,512 B), `topdown_rpg.exe` (1,001,984 B), `space_shooter.exe` (1,008,640 B), `puzzle_game.exe` (993,280 B), `studio.exe` (691,200 B) |

---

## Part 4: Features SantientPHP & `sphc` Should Have Had Built-In

Building a modular 2D engine, Studio editor, and four playable games purely in SantientPHP (`sphc 0.2.2`) required working around multiple compiler codegen bugs and missing standard-library/language primitives. Having the following features built into SantientPHP / `sphc` would have prevented the hardest bugs and cut boilerplate significantly:

### 1. Compiler Codegen & Win64 ABI Correctness (`sphc`)
- **Reliable `-O1` / `-O2` / `-O3` Optimization Passes**: `Mem2RegPass`, dead-store elimination, and store-to-load forwarding miscompiled loop-carried variables in nested `if/else` blocks, chained value-returned structs, inline `f32x4` SIMD temporaries (`test_math`), stack-allocated interface temporaries (`test_scene_mgr_events`), and froze `bin/game.exe`'s main window loop against `WM_CLOSE`. All games and most complex tests had to be forced to `-O0`.
- **Byte-Accurate `*u8` Loads & Stores**: Dereferencing `*u8` pointers (`*p = v as u8`, `(*p) as i32`) emitted 32-bit word accesses rather than single-byte loads/stores, corrupting strings and binary readers (`SpFmtBuf`) until replaced everywhere with aligned-word bitmask helpers (`sp_byte_get` / `sp_byte_set` in `framework/core/runtime_ffi.sph`).
- **Correct `-O0` Multi-Arg Register & Interface ABI Passing**:
  - Passing a function call directly as the 4th argument of a multi-argument function (e.g., `sp_texture_set_pixel(tex, x, y, fn())`) clobbered the 4th argument with the 3rd under `-O0`, turning textures transparent unless captured in a local `let` variable first.
  - Passing fat interface values (`SpRenderBackend` `{ ptr, vtable }`) alongside floats/pointers in helper functions with 4+ parameters corrupted stack/register arguments and hung UI rendering (`puzzle_game.exe`, `studio.exe`, `test_ui`), requiring interface helpers to be restricted to `<= 2` GPR parameters (`COMPILER_CONSTRAINTS.md`).
- **Safe Struct Assignment & Nested Struct Member Access**:
  - Assigning returned structs onto fields inside dereferenced parent structs (`p.anim = sp_anim_play(...)`) could overwrite adjacent struct fields under `-O0` (clobbering `p.health` to `0` on Frame 1 in Bigfoot), requiring field reordering, `guard_pad` fields, and `memcpy`/scalar copy workarounds.
  - Accessing `(*ptr).nested_struct.field` or `&((*ptr).nested_struct)` could miscompute offsets, forcing manual index/generation flattening (`idx`, `gen`) or separate heap allocations.

### 2. Language Semantics & Type System
- **Enums Allowed in Struct Fields**: Struct fields are validated before enum declarations in `sphc`, forcing `i32` integer constants everywhere instead of type-safe enums (`SpEngineConfig.renderer`, widget kinds, anchors, AI states).
- **Fixed-Size Array Fields (`[T; N]`) on Value Structs**: Fixed arrays could not be stored reliably inside value structs like `SpMat3` and `SpRawInput`, requiring manual scalar unrolling (`m00..m22`, `k0..k3`).
- **Zero-Cost `Result<T, E>` / `Option<T>` Value Semantics**: `Result<LargeStruct, E>.unwrap()` mis-handled large structs across value boundaries and leaked `sph_result` slabs if `.destroy()` was omitted, forcing C-style `bool` functions with out-pointers (`sp_engine_init(cfg, &ctx, &err)`).
- **Generics & Closures / Function Pointers**: Without generic containers (`Vec<T>`, `Map<K, V>`) or lambdas/function pointers, ECS storage, UI widgets, event dispatch (`SpEventBus`), prefab overrides, and AI trees required raw byte-offset pointer arithmetic and boilerplate interface wrapper classes.

### 3. Memory & String Management
- **Non-Leaking Strings & Safe Formatting**: String concatenation (`a + b`) allocates via `malloc` with no RAII, reference counting, or GC, making normal string formatting leak memory in per-frame loops (`COMPILER_CONSTRAINTS.md`). Built-in formatted string building (`format!` / `sprintf` into stack/arena buffers) and native `*u8`/slice-to-`string` interop would have removed `SpFmtBuf` workarounds and allowed `SpUiNode.text_buf` to pass straight to `draw_text`.
- **RAII / Scope-Based Destructors (`drop`)**: Every subsystem required explicit `*_create` / `*_destroy` pairing and leak audits (`sph_alloc_count() == sph_free_count()`) instead of compiler-enforced deterministic cleanup on scope exit.

### 4. Standard Library, Platform & Developer Tooling
- **Generic Collections & Data/Media Decoders in Stdlib**: Writing dynamic arrays, hash maps, binary readers, DEFLATE/PNG/BMP/TGA/WAV decoders, and `.spscene`/save serializers from raw `sph_alloc` + `memcpy` added thousands of lines of low-level code under `framework/assets/`, `framework/scene/`, and `framework/gameplay/`.
- **Modular System Bindings Without App Coupling**: `lib/libsph_gui.a` bundled Win32 window/audio support alongside Bigfoot-specific `.rdata` asset paths and chiptune tracks, forcing us to maintain our own Win32/WGL/WinMM/XInput FFI layer (`framework/platform/win32_ffi.sph`).
- **Built-In Test Framework & Subsystem Control**: Native `#[test]` discovery/execution (instead of custom PowerShell harness scripts in `scripts/run_tests.ps1`) plus explicit CLI vs GUI subsystem flags (without Win32 imports forcing silent GUI-subsystem binaries) would have made stdout diagnostics immediate.
- **Runtime Safety & Debug Tooling**: Bounds checking, null-pointer traps, native PDB/DWARF stack traces, and sanitizer instrumentation (`ASan`/`UBSan`) would have surfaced struct-overwrite and `-O0` register-clobbering bugs immediately instead of relying on Win32 `PrintWindow` visual diffs and binary bisection.


