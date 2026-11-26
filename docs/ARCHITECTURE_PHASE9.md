# Phase Nine Architecture — SantientPHP Game Studio (v0.6.0)

## Overview
Phase 9 introduces **SantientPHP Game Studio** (`studio/`), a standalone visual editor executable (`studio.exe`) built atop `framework/` and the Phase 8 `framework/ui/` system.

## Modules (`studio/`)
- **`studio/project_mgr.sph`**: Project templates (`Empty`, `Platformer`, `TopDown`, `Shooter`, `Puzzle`), `sph.toml` + starter `main.sph` generation, project validation, and `sphc build` command builder.
- **`studio/undo_redo.sph`**: `SpStudioCmdStack` supporting both **Undo (`Ctrl+Z`)** and **Redo (`Ctrl+Y`)** for entity transforms and tilemap cell edits.
- **`studio/scene_editor.sph`**: `SpStudioEditor` with viewport pan/zoom, configurable grid snap, `Translate` / `Rotate` / `Scale` gizmos, parent-child reparenting, and `.spscene` save/load.
- **`studio/inspector.sph`**: Live editing of `TransformComp`, `SpriteComp`, `RigidBodyComp`, and `SpUiNode` properties with undo/redo integration.
- **`studio/asset_browser.sph`**: Asset registry view with case-insensitive substring search, kind filtering, thumbnail metadata, and existence validation.
- **`studio/tile_anim_editor.sph`**: Multi-layer tilemap brush painter (with undo/redo & collision overlay) and `SpAnimController` timeline frame/event scrubber.
- **`studio/playtest.sph`**: `SpStudioPlayState` (`Play` / `Pause` / `Step` / `Restart`), physics collider and `SpNavGrid` debug draw overlays, and `SpStudioLogStream` console ring buffer.
- **`studio/studio_app.sph` & `studio/main.sph`**: Main Studio UI shell (toolbar, hierarchy, inspector, asset browser) and `studio.exe` entry point.

## Verification
- Automated suite: [test_studio.sph](file:///c:/Users/waula/OneDrive/Desktop/game/tests/framework/test_studio.sph) verifies all Studio subsystems end-to-end with zero heap leaks (`sph_alloc_count == sph_free_count && sph_current_bytes == 0`).
- Standalone binary: `sphc build studio/main.sph --gui -O0 -o bin/studio.exe`.

