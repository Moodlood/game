# Phase Eleven Architecture — Independent Game Validation (v0.8.0)

## Overview
Phase 11 validates the public `framework/` APIs across **four independent standalone games** under `games/`, each built strictly against public `framework/` modules with zero edits to `framework/` internals.

## Independent Games (`games/`)
1. **Bigfoot Platformer** ([main.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/bigfoot/main.sph), [bigfoot_fw.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/bigfoot/bigfoot_fw.sph)):
   - Retains the full playable Bigfoot executable (`bin/game.exe`) while adding `SpBigfootFwScene` exercising `SpEcsWorld`, `SpPhysicsWorld`, `SpTilemap`, `SpParticlePool`, `SpCamera2D`, `SpInputSystem`, and `SpAnimController`.
2. **Top-Down RPG** ([rpg_core.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/topdown_rpg/rpg_core.sph), [main.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/topdown_rpg/main.sph)):
   - 4-directional movement, NPC dialogue UI (`SpUiContext`), quest & inventory state, A* pathfinding enemies (`SpNavGrid`), multi-map transitions, and atomic save/load slots (`SpSaveDoc`). Compiles to `bin/topdown_rpg.exe`.
3. **Arcade Space Shooter** ([shooter_core.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/space_shooter/shooter_core.sph), [main.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/space_shooter/main.sph)):
   - Object-pooled bullets (`SpBlockPool`), wave spawner, steering AI (`sp_steer_seek_ptr`), spatial-hash physics (`SpPhysicsWorld`), SIMD particle trails (`SpParticlePool`), HUD, and multi-bus `SpAudioMixer`. Compiles to `bin/space_shooter.exe`.
4. **Grid Puzzle Game** ([puzzle_core.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/puzzle_game/puzzle_core.sph), [main.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/puzzle_game/main.sph)):
   - Sokoban grid logic (`SpTileGrid`), move undo/redo history, UI tweens (`sp_ui_start_tween`), input remapping (`sp_input_rebind_key`), and progress saving. Compiles to `bin/puzzle_game.exe`.

## Verification
- Automated validation: [test_games_validation.sph](file:///c:/Users/waula/OneDrive/Desktop/game/tests/framework/test_games_validation.sph) exercises all 4 games end-to-end with zero heap leaks.
- All 4 executables compile cleanly with `sphc build --gui -O0`.

