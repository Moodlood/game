# SantientPHP 2D Game Framework — 10 Step-by-Step Tutorials (`v1.0.0`)

## Tutorial 1: Hello Window & Game Loop
Create a Win32 window with `sp_window_create`, step `SpClock` with `sp_clock_tick`, clear a `SpCanvas`, and present via `sp_canvas_present`. See [main.sph](file:///c:/Users/waula/OneDrive/Desktop/game/games/puzzle_game/main.sph).

## Tutorial 2: Sprites & Sorted Batching
Create `SpTextureManager` and `SpSpriteBatch`, submit `SpSprite` commands with `layer` and `sort_order`, then call `sp_batch_flush` to render via `SpRenderBackend` (Software Canvas or OpenGL).

## Tutorial 3: Camera2D, Follow & Screen Shake
Initialize `SpCamera2D` with `sp_camera_create(0, 0, w, h)`, smoothly follow targets with `sp_camera_follow`, add trauma via `sp_camera_add_trauma`, and convert coordinates with `sp_camera_world_to_screen`.

## Tutorial 4: Entities, Hierarchies & Sparse ECS
Create `SpEcsWorld` (`sp_ecs_create`), spawn entities (`sp_ecs_create_entity`), attach `SpTransformComp` / `SpSpriteComp`, reparent with `sp_obj_set_parent`, and sync world matrices via `sp_transform_sync_all`.

## Tutorial 5: 2D Physics, Colliders & Raycasts
Create `SpPhysicsWorld` (`sp_phys_world_create`), add static/dynamic/kinematic `SpRigidBody2D` bodies with AABB/Circle/OBB/Capsule/Polygon shapes, subscribe to `SP_EV_COLLISION_*`, and cast rays with `sp_phys_raycast`.

## Tutorial 6: Multi-Layer Tilemaps & Auto-Tiling
Create `SpTilemap` (`sp_tilemap_create`), paint background/collision/foreground layers with `sp_tilemap_set`, compute 4-bit/8-bit auto-tile masks (`sp_tilemap_autotile_mask4`), and cull chunks during rendering.

## Tutorial 7: Sprite State Machines & 2D Skeletons
Build `SpAnimController` (`sp_anim_ctrl_create`), add clips/frames/events, define parameter transitions (`bool`/`i32`/`f32`), and step `sp_anim_ctrl_update` or `SpSkeleton2D` FK chains.

## Tutorial 8: WinMM Audio Mixer & Remappable Input
Initialize `SpAudioMixer` (`sp_audio_mixer_create`) with Master/Music/SFX/UI buses and bind keyboard/mouse/XInput actions via `SpInputSystem` (`sp_input_bind_key`, `sp_input_rebind_key`).

## Tutorial 9: Screen-Space UI & Eased Tweens
Create `*SpUiContext` (`sp_ui_ctx_create`), build anchored `Panel`/`Button`/`Slider`/`Checkbox`/`TextInput`/`VBox` widgets, solve layout with `sp_ui_layout_solve`, animate via `sp_ui_start_tween`, and draw with `sp_ui_render`.

## Tutorial 10: Packaging & Release Distribution
Run `.\scripts\package.ps1 -Target games/bigfoot/main.sph -Name bigfoot -Release` to compile `-O2`/`-O3` binaries (or `-DebugSymbols` with `-g`), embed `assets/icon.ico`, stage assets, and run a standalone launch smoke check.

