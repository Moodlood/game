# SantientPHP Game Studio — User Manual (`v1.0.0`)

## Launching Studio
Build and run the standalone editor:
```powershell
sphc build studio/main.sph --gui -O0 -o bin/studio.exe
.\bin\studio.exe
```

## Workspace Panels
- **Toolbar**: Quick actions for **Play**, **Pause**, **Step Frame**, **Undo (`Ctrl+Z`)**, **Redo (`Ctrl+Y`)**, and **Save (`.spscene`)**.
- **Project Manager (`studio/project_mgr.sph`)**: Create projects from 5 templates (`Empty`, `Platformer`, `TopDown`, `Shooter`, `Puzzle`), validate `sph.toml` + entry files, and generate `sphc build` release commands.
- **Hierarchy & Scene Editor (`studio/scene_editor.sph`)**: Pan/zoom viewport camera, snap entities to configurable grid (`16px` default), manipulate entities with `Translate`/`Rotate`/`Scale` gizmos, reparent entities in the hierarchy, and save/load `.spscene` files.
- **Inspector (`studio/inspector.sph`)**: Edit `SpTransformComp`, `SpSpriteComp`, `SpRigidBodyComp`, and `SpUiNode` properties with automatic command-stack recording.
- **Asset Browser (`studio/asset_browser.sph`)**: Filter project assets by kind (`Texture`, `Audio`, `Font`, `Scene`, `Tilemap`, `Prefab`) and case-insensitive substring query.
- **Tilemap & Animation Editors (`studio/tile_anim_editor.sph`)**: Multi-layer tile painting with collision overlay and undo/redo, plus `SpAnimController` timeline frame/event editing.
- **Playtest & Runtime Debugger (`studio/playtest.sph`)**: Toggle `Play`/`Pause`/`Step`/`Restart`, inspect collider and `SpNavGrid` debug overlays, and monitor the live console log ring buffer.

