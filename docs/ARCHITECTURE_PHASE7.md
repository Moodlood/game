# SantientPHP 2D Game Framework — Phase Seven (`v0.5.0`)

## Additional Gameplay Systems (`framework/gameplay/`)

- **`particles.sph`**: SoA `SpParticlePool` with `f32x4` SIMD batch integration, `SpParticleEmitter` (cone spread, gravity, drag, size/color curves, burst & continuous modes), and `SpSpriteBatch` rendering.
- **`tilemap.sph`**: Multi-layer `SpTilemap` (Background, Collision, Foreground, Metadata) with `16x16` dirty-cache chunks, viewport chunk culling, animated tile cycles, and 4-bit/8-bit auto-tiling masks.
- **`prefab.sph`**: `SpPrefabRegistry` supporting entity+component templates, nested child prefabs, per-instance property overrides, and recursive instantiation into `SpObjectTable`/`SpEcsWorld`.
- **`ai.sph`**: `SpAiFsm`, `SpBehaviorTree` (`Sequence`/`Selector`/`Inverter`/`Leaf`), `SpUtilityScorer`, `SpSteering` (`Seek`/`Flee`/`Arrive`/`Wander`/`Avoid`), and radius perception.
- **`nav.sph`**: `SpNavGrid` A* pathfinding with dynamic obstacle cost updates, binary min-heap open set, and line-of-sight string-pulling path smoothing.
- **`save.sph`**: `SpSaveDoc` versioned save slots (`v1 -> v2` migration), deterministic binary serialization, and atomic write-to-temp + `MoveFileExA` rename.

