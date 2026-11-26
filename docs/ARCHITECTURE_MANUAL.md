# SantientPHP 2D Game Framework — Architecture Manual (`v1.0.0`)

## 1. Design Philosophy
The **SantientPHP 2D Game Framework** is a native, self-contained 2D game engine and editor suite built in SantientPHP (`.sph` compiled by `sphc`) using Win32, WGL/OpenGL, and WinMM system libraries with zero external C runtime dependencies beyond `libsph_gui.a`.

Key invariants enforced across all subsystems:
- **Strict Dependency DAG**: `framework/` never imports from `games/` or `studio/`.
- **Explicit Contexts**: No hidden global mutable state; subsystems are owned by explicit context pointers/handles (`*SpUiContext`, `SpEcsWorld`, `SpPhysicsWorld`, etc.).
- **Zero Heap Leaks**: Every `sph_alloc` pairs deterministically with `sph_free` during shutdown; per-frame scratch uses `SpFrameArena` and formatting uses `SpFmtBuf`.

## 2. Subsystem Overview
- **Core (`framework/core/`)**: `error.sph`, `fmt.sph`, `log.sph`, `config.sph`, `engine.sph`, `mem.sph` (`SpFrameArena`, `SpBlockPool`), `jobs.sph`, `profiler.sph`, `crash.sph`.
- **Math (`framework/math/`)**: `scalar.sph`, `vec.sph`, `geom.sph`, `transform.sph`, `color.sph`, `easing.sph`, `simd.sph` (128-bit `f32x4` with scalar parity).
- **Platform (`framework/platform/`)**: Win32 window, QPC clock, raw input, and Win32/WGL/WinMM FFI.
- **Scene (`framework/scene/`)**: Generational `SpEntityId` object table, sparse-set + archetype `SpEcsWorld`, hierarchical transforms, priority `SpEventBus`, `SpSceneManager` stack, and `.spscene` serialization.
- **Graphics (`framework/gfx/`)**: Unified `SpRenderBackend`, `SpCanvasBackend`, `SpGlBackend`, sorted `SpSpriteBatch`, `SpCamera2D`, `SpLighting` + `SpPostFx`, `SpTextureManager`, `SpShaderManager`.
- **Physics (`framework/physics/`)**: `SpPhysicsWorld`, `AABB`/`Circle`/`OBB`/`Capsule`/`ConvexPolygon` shapes, `SpSpatialHash`, SAT narrowphase, CCD, triggers, raycasts, and sequential-impulse joints.
- **Assets (`framework/assets/`)**: `SpAssetManager` handle/refcount cache, native BMP/TGA/PNG/WAV/font decoders, hot reload polling.
- **Audio, Animation & Input (`framework/audio/`, `anim/`, `input/`)**: Lock-free WinMM PCM `SpAudioMixer`, `SpAnimStateMachine`, `SpSkeleton2D`, XInput + remappable `SpInputSystem`.
- **Gameplay (`framework/gameplay/`)**: SIMD `SpParticlePool`, chunked `SpTilemap`, `SpPrefab`, FSM/BT/Utility/Steering AI, A* `SpNavGrid`, versioned atomic `SpSaveDoc`.
- **UI (`framework/ui/`)**: Screen-space `SpUiContext`, 9-point + stretch anchors, `HBox`/`VBox`/`Grid`, DPI scaling, mouse/keyboard focus, bubbling events, and eased tweens.
- **Studio (`studio/`)**: Standalone `studio.exe` with Project Manager, Scene Editor, Gizmos, Ctrl+Z/Y Undo/Redo, Inspector, Asset Browser, Tilemap/Anim Editors, and Playtest Debugger.

## 3. Umbrella Import
Games import [framework.sph](file:///c:/Users/waula/OneDrive/Desktop/game/framework/framework.sph) to access the complete `v1.0.0` public API surface.

