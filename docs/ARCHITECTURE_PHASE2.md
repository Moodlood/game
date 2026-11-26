# Phase Two Architecture (`v0.2.1`) — Core Game Framework

Phase Two adds a modular, zero-leak, general-purpose GameObject, Sparse-Set & Archetype ECS, Transform Hierarchy, Event Bus, Scene Manager, and deterministic `.spscene` serialization layer inside `framework/scene/` while keeping `games/bigfoot/` compiling cleanly and requiring zero compiler/runtime modifications to `santientphp` (`sphc v0.2.2`).

## 1. Module Inventory (`framework/scene/`)

| Module | Primary Types & Entry Points | Responsibilities |
| :--- | :--- | :--- |
| `framework/scene/object.sph` | `SpEntityId`, `SpObjectTable`, `sp_object_table_create/destroy`, `sp_obj_create`, `sp_obj_set_parent`, `sp_obj_destroy_deferred`, `sp_obj_find_by_name/tag` | Heap-allocated SoA metadata pool with generational slot IDs (`index`, `generation`), O(1) parent/child/sibling links with ancestor cycle prevention, `active`/`visible`/`persistent` flags (`*i32`), and active-in-hierarchy checks. |
| `framework/scene/ecs.sph` | `SpEcsWorld`, `SpComponentPool`, `SpArchetypeBucket`, `SpCompLifecycleHandler`, built-in components (`0..7`), `sp_ecs_register_component`, `sp_ecs_attach_raw`, `sp_ecs_query_mask`, `sp_ecs_flush_destroyed`, `sp_ecs_clear_non_persistent` | Contiguous sparse-set pools for O(1) lookup and O(1) swap-and-pop removal, runtime custom component registration up to 64-bit `i64` signatures (`8..63`), archetype buckets for multi-component queries, lifecycle callbacks (enable/disable/destroy), and recursive subtree teardown. |
| `framework/scene/transform_system.sph` | `sp_xform_set_parent`, `sp_xform_set_local_pos/rot/scale`, `sp_xform_mark_dirty`, `sp_xform_sync_hierarchy`, `sp_xform_get_world` | Root-down topological transform synchronization (`m00..m22` world matrix + `world_x/y/rot/sx/sy`), dirty subtree propagation (skipping clean subtrees), and on-demand ancestor chain evaluation (`sp_xform_get_world`). |
| `framework/scene/events.sph` | `SpEvent`, `SpEventListener`, `SpEventBus`, `sp_ev_*`, `sp_event_subscribe/unsubscribe`, `sp_event_emit`, `sp_event_post`, `sp_event_dispatch_queued` | Dual-mode event bus: immediate synchronous emission and priority-ordered queued dispatch (`sp_event_post` + `sp_event_dispatch_queued`) with deferred unsubscription safety (`dispatch_depth`) during re-entrant callbacks. |
| `framework/scene/scene_manager.sph` | `SpScene`, `SpSceneEnv`, `SpSceneManager`, `sp_scene_register`, `sp_scene_request_switch`, `sp_scene_push/pop`, `sp_scene_update`, `sp_scene_render` | Named scene registry, multi-scene additive/overlay stack (`push`/`pop`), frame-boundary deferred switching, eased quad fade transitions (`trans_phase` 1/2), and non-persistent entity reclamation across scene changes. |
| `framework/scene/scene_io.sph` | `sp_scene_save_file`, `sp_scene_load_file` | Zero-leak pipe-delimited ASCII `.spscene` serializer/deserializer preserving entities, names, tags, layers, active/visible/persistent flags, parent-child hierarchy, and Transform/Sprite/RigidBody/Collider components. |

## 2. Deterministic `.spscene` File Format

Record types written by `sp_scene_save_file` and restored with fresh generational IDs + remapped hierarchy by `sp_scene_load_file`:

- `SCENE|<scene_name>|1`
- `ENT|<slot>|<name>|<tag>|<layer>|<active>|<visible>|<persistent>|<parent_slot>`
- `XFORM|<slot>|<local_x>|<local_y>|<local_rot>|<local_sx>|<local_sy>`
- `SPR|<slot>|<texture_id>|<src_x>|<src_y>|<src_w>|<src_h>|<color>|<flip_x>|<flip_y>|<layer>|<sort_order>`
- `RB|<slot>|<body_kind>|<vel_x>|<vel_y>|<mass>|<gravity_scale>|<drag>|<restitution>|<friction>`
- `COL|<slot>|<shape_kind>|<offset_x>|<offset_y>|<size_w>|<size_h>|<radius>|<layer_mask>|<collide_mask>|<is_trigger>`

## 3. Verified `sphc v0.2.2` Codegen Constraints & Engine Workarounds

Probing and fixing Phase Two failures against the unmodified compiler (`sphc v0.2.2`) established the following invariants, all enforced cleanly inside `framework/`:

1. **`*u8` access width (`0xC0000374` / garbled byte reads)**: `*u8` dereference reads/writes emit 32-bit/multi-byte memory operations. Flag arrays use `*i32` (4-byte aligned), byte buffers use `+8` trailing guard bytes, bulk operations use UCRT `memcpy`/`memset`, and string/line byte parsing uses `sp_byte_get` / `sp_byte_set` (`*i32` aligned word masking in `framework/core/runtime_ffi.sph`).
2. **Flat component & event structs**: Nested `struct` fields inside another `struct` store stack addresses on temporary construction, which become invalid across calls. All ECS component structs (`SpTransformComp`, `SpSpriteComp`, `SpRigidBodyComp`, `SpColliderComp`, `SpAnimatorComp`, `SpAudioSourceComp`, `SpParticleEmitterComp`, `SpCameraComp`), `SpEvent`, and `SpSceneManager` use flat inline primitive/pointer fields, and `SpEcsWorld.objects` is a heap `*SpObjectTable`.
3. **Zero whole-struct `*ptr` loads/stores & zero `&ref_param` forwarding**: Writing `*ptr = struct_val` emits an 8-byte pointer store rather than an aggregate copy, and `&param` on a `&T` parameter yields `**T`. All dynamic slots copy via `memcpy` or scalar field assignment, and scene/event/ECS APIs pass explicit `*SpEcsWorld` / `*SpEventBus` / `*SpSceneEnv` pointers cleanly.
4. **Virtual call argument count (`SpSceneEnv`)**: Passing 4+ register arguments through an interface vtable call collides with the compiler's `r9` scratch register during indirect dispatch; `SpScene` callbacks take `(env: *SpSceneEnv)` / `(env: *SpSceneEnv, dt: f32)` so virtual calls use at most 2 GPR arguments.
5. **Optimizer profile (`scripts/run_tests.ps1`)**: `test_core`, `test_tile_grid`, `test_engine_lifecycle`, and `test_scene_ecs` compile and pass at `-O2`; `test_math` and `test_scene_mgr_events` compile and pass at `-O0` because `-O2` DSE/SLF drops chained struct temporaries / stack interface fat-pointer slots.

## 4. Verification Summary

- `tests/framework/test_scene_ecs.sph`: verifies generational IDs, stale handle invalidation after slot reuse, hierarchy cycle prevention, active-in-hierarchy propagation, dirty-subtree world transform sync, sparse-set runtime custom component registration, multi-component archetype queries, component lifecycle callbacks, and zero heap leaks (`sph_alloc_count() == sph_free_count()`, `sph_current_bytes() == 0`).
- `tests/framework/test_scene_mgr_events.sph`: verifies priority-ordered `SpEventBus` queue dispatch, synchronous emission + consumption, safe deferred unsubscribe during re-entrant `on_event`, deferred `SpSceneManager` switch + quad-eased fade transitions, push/pop scene overlay stack, persistent entity preservation across scene switches, `.spscene` save/load round-trip fidelity, and zero heap leaks.

