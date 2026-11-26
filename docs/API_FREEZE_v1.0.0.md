# SantientPHP 2D Game Framework — `v1.0.0` API Freeze & SemVer Policy

## Version Policy (SemVer)
As of **v1.0.0**, all public APIs exposed via [framework.sph](file:///c:/Users/waula/OneDrive/Desktop/game/framework/framework.sph) follow Semantic Versioning:
- **MAJOR (`1.x.x` -> `2.0.0`)**: Breaking changes to existing `Sp*` struct layouts, `sp_*` function signatures, or `interface` contracts.
- **MINOR (`1.0.x` -> `1.1.0`)**: Backward-compatible new subsystems, widgets, decoders, or helper functions.
- **PATCH (`1.0.0` -> `1.0.1`)**: Bug fixes, performance improvements, and compiler workaround hardening without signature breaks.

## Frozen Public Modules (`framework/`)
- `core/`: `error`, `fmt`, `log`, `config`, `engine`, `mem`, `jobs`, `profiler`, `crash`
- `math/`: `scalar`, `vec`, `geom`, `transform`, `color`, `easing`, `simd`
- `platform/`: `win32_ffi`, `time`, `window`, `input_raw`
- `gfx/`: `canvas`, `texture`, `gl_context`, `camera`, `texture_manager`, `shader`, `backend`, `sprite_batch`, `canvas_backend`, `gl_backend`, `renderer`, `lighting`, `post_fx`
- `physics/`: `aabb`, `spatial_grid`, `body`, `shapes`, `spatial_hash`, `narrowphase`, `world`, `joints`, `queries`
- `assets/`: `binary`, `image_decoders`, `audio_decoder`, `font_asset`, `data_assets`, `asset_manager`
- `audio/`, `anim/`, `input/`: `audio_legacy`, `mixer`, `sprite_anim`, `anim_state_machine`, `skeleton2d`, `gamepad`, `input_system`
- `scene/`: `object`, `ecs`, `transform_system`, `events`, `scene_manager`, `scene_io`
- `gameplay/`: `particles`, `tilemap`, `prefab`, `ai`, `nav`, `save`
- `ui/`: `ui_theme`, `ui_tree`, `ui_input`, `ui_render`

## Legacy Phase 1 Compatibility Adapters (Deprecated for New Projects)
New games must use `SpEcsWorld`, `SpPhysicsWorld`, `SpAudioMixer`, and `SpTilemap`. The following Phase 1 adapters remain solely for backward compatibility with legacy Bigfoot gameplay:
- [audio_legacy.sph](file:///c:/Users/waula/OneDrive/Desktop/game/framework/audio/audio_legacy.sph) (`sph_audio_*` runtime wrappers)
- [entities.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/bigfoot/entities.sph) & [editor.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/bigfoot/editor.sph)

