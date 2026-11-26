# Phase One Architecture (`v0.2.0`) — Refactoring & Foundation

## 1. Overview
Phase One (`v0.2.0`) separates reusable 2D engine capabilities from the Bigfoot platformer without modifying `santientphp` (`sphc v0.2.2`) or prebuilt runtime archives (`lib/`). Every framework module lives under `framework/`, while Bigfoot-specific gameplay, assets, animations, levels, audio cue mappings, triggers, and interactive editor live under `games/bigfoot/`.

## 2. Directory Ownership
```text
game/
├── framework/                  # Reusable, game-agnostic 2D framework (v0.2.0)
│   ├── framework.sph           # Umbrella public API import
│   ├── core/
│   │   ├── runtime_ffi.sph     # Slab allocator, leak stats, string/file/CRT FFI
│   │   ├── error.sph           # SpError & standardized status codes
│   │   ├── fmt.sph             # SpFmtBuf reusable zero-leak byte formatting buffer
│   │   ├── log.sph             # SpLogger timestamped console/file logger
│   │   ├── config.sph          # SpEngineConfig & pre-init validation
│   │   └── engine.sph          # SpEngineContext, SpGameApp interface, sp_engine_run loop
│   ├── math/
│   │   ├── scalar.sph          # Trig FFI (sinf/cosf/atan2f/...), clamping, lerp
│   │   ├── vec.sph             # SpVec2, SpVec2i, SpVec3 vector operations
│   │   ├── geom.sph            # SpRect, SpRecti, SpBounds, SpCircle, SpSegment intersections
│   │   ├── transform.sph       # SpTransform2D & 3x3 affine SpMat3 (inverse, TRS)
│   │   ├── color.sph           # SpColor, SpColorF, ARGB packing, palette constants
│   │   ├── easing.sph          # Easing curves (Quad, Cubic, Sine, Back, Bounce)
│   │   ├── simd.sph            # f32x4 SIMD acceleration + scalar parity fallbacks
│   │   └── math.sph            # Math umbrella import
│   ├── platform/
│   │   ├── win32_ffi.sph       # Centralized user32/gdi32/kernel32 & GUI FFI declarations
│   │   ├── time.sph            # SpClock (QueryPerformanceCounter)
│   │   ├── window.sph          # SpWindow lifecycle & fullscreen toggle
│   │   └── input_raw.sph       # SpRawInput compact 256-bit key state bitmasks
│   ├── gfx/
│   │   ├── canvas.sph          # Framework-owned SpCanvas SIMD fill/primitives/5x7 text
│   │   ├── texture.sph         # SpTexture & alpha-aware sprite blitting
│   │   ├── gl_context.sph      # Hardware OpenGL 2D surface context
│   │   └── lighting.sph        # Framework-owned SIMD f32x4 2D radial SpLightmap
│   ├── physics/
│   │   ├── aabb.sph            # SpAABB overlap & MTV queries
│   │   ├── spatial_grid.sph    # SpSpatialGrid broadphase buckets
│   │   └── body.sph            # Euler kinematic step & drag helpers
│   ├── fx/
│   │   └── particle.sph        # SpParticle & SpParticleConfig
│   ├── world/
│   │   └── tile_grid.sph       # SpTileGrid, 4-bit auto-tiling, zero-leak ASCII save/load
│   ├── anim/
│   │   └── sprite_anim.sph     # Data-driven SpAnimClipDesc & SpAnimState stepper
│   └── audio/
│       └── audio_legacy.sph    # Thin compatibility wrapper for prebuilt WinMM chiptune SFX/BGM
├── games/bigfoot/              # Separated Bigfoot Platformer implementation
│   ├── main.sph                # BigfootApp implementing SpGameApp
│   ├── tiles.sph               # Bigfoot tile semantics & biome palette
│   ├── assets.sph              # Procedural 128x128 atlas + sph_canvas_inject_bigfoot wrapper
│   ├── animations.sph          # Bigfoot clip metadata
│   ├── audio.sph               # Bigfoot SFX/BGM semantic cues
│   ├── entities.sph            # Bigfoot/Slime/Drone/Turret/Sky Knight boss archetypes
│   ├── triggers.sph            # Story shrine/warning signposts
│   ├── levels.sph              # Handcrafted Trilogy + PCG + Boss Arena + SpFmtBuf titles
│   ├── editor.sph              # Interactive Level Editor (Ctrl+Z/Ctrl+Y, F5 playtest, ASCII save/load)
│   └── platformer.sph          # Gameplay loop, HUD (zero-alloc SpFmtBuf), SIMD SpLightmap pass
└── tests/framework/            # Automated Phase One regression tests & runner
```

## 3. Linker & Runtime Audit (`lib/libsph_gui.a`)
- `lib/libsph_gui.a` contains one COFF object (`gui.c.obj`) compiled with `-ffunction-sections` (`objdump -h lib/libsph_gui.a` shows `.text$sph_canvas_inject_bigfoot`, `.text$sph_audio_init`, `.rdata$s_bigfoot_pixels`, `.rdata$TRACK_GREENFIELD`..`TRACK_BOSS`) plus shared `.rdata` (`0x350` bytes).
- `sphc` (`Linker.cpp`) links executables with `-s -pipe -Wl,--gc-sections`.
- **Verified results (`objdump -p`, `strings`)**:
  - Framework-only console binaries (`bin/tests/test_math.exe`) do not reference any GUI/audio symbol and omit `libsph_gui.a` entirely (linking only `KERNEL32.dll` and `api-ms-win-crt-*`).
  - Framework executables that initialize Win32 windows/canvas/audio via `libsph_gui.a` (`test_engine_lifecycle.exe`, `bin/game.exe`) allow `--gc-sections` to strip unreferenced function sections (`.text$sph_canvas_inject_bigfoot`) and separate `.rdata$*` pixel/BGM tables when unused, **but** still retain `gui.c.obj`'s shared `.rdata` string literals (`"bigfoot.bmp"`, `"bin/bigfoot.bmp"`) and Windows DLL imports (`COMCTL32.dll`, `comdlg32.dll`, `GDI32.dll`, `OPENGL32.dll`, `USER32.dll`, `WINMM.dll`, `ole32.dll`).
  - Complete removal of shared `.rdata` strings from `libsph_gui.a` is deferred to Phase Three when pure Win32 windowing (`CreateWindowExW`/`WNDCLASSEXW`) and `waveOutOpen` synthesis replace `libsph_gui.a`.

## 4. Verified `sphc v0.2.2` Compiler Constraints & Mitigations
Testing against `sphc v0.2.2` without modifying compiler source surfaced five concrete rules incorporated into `framework/`:
1. **No `enum` inside `struct` fields**: Struct fields are validated before enum declarations; use `i32` constants for struct-stored tags (`SpEngineConfig.renderer`, `SpEngineConfig.log_level`).
2. **`unsafe` required for pointer casts**: Both `ptr as i64` and integer-to-pointer / pointer-to-pointer casts must live inside `unsafe { ... }`.
3. **No `[T; N]` fixed-array fields or `Result<LargeStruct, E>.unwrap()` across value boundaries**:
   - `Result<SpEngineContext, SpError>.unwrap()` returns a pointer interpreted inconsistently across large struct assignment and allocates a `sph_result` slab if `.destroy()` is skipped. Engine initialization therefore uses out-parameters: `sp_engine_init(cfg, &ctx, &err): bool`.
   - `SpMat3` and `SpRawInput` use explicit scalar fields (`m00..m22`, `k0..k3`) rather than `[f32; 9]` / `[i64; 4]` value fields.
4. **Optimizer passes (`-O1`..`-O3`) miscompile specific patterns in `sphc v0.2.2`**:
   - `Mem2RegPass` can corrupt loop-carried PHI nodes when mutating variables across nested `if/else` blocks (`sp_tile_grid_load_ascii` was refactored with `&col, &row` via `sp_tile_grid_step_ascii`, passing under `-O2`).
   - `-O1`..`-O3` store-to-load/dead-store passes corrupt chained value-returned structs and `f32x4` temporaries (`test_math`), and `-O2`/`-O3` froze `bin/game.exe`'s main loop against `WM_CLOSE`.
   - **`sph.toml` (`optimization = "0"`) and `build.ps1` therefore default safely to `-O0`** for `bin/game.exe` (verified clean startup, OpenGL probe, 60 FPS loop, and `WM_CLOSE` exit code `0`), while `scripts/run_tests.ps1` validates `test_math` at `-O0` and `test_core`, `test_tile_grid`, and `test_engine_lifecycle` at `-O2`.
5. **String concatenation (`+`) leaks `malloc` buffers**: Hot paths (HUD, telemetry, FPS counter, PCG titles, timestamped logging, ASCII tile saving) use `SpFmtBuf` + `sp_canvas_draw_fmt_buf` / `sp_fmt_print_line` / `sp_fmt_append_file_line` with zero per-frame allocations.

