# Phase Four Architecture (`v0.3.1`) — Physics & Collision Framework

Phase Four delivers a general-purpose, deterministic 2D rigid-body physics and collision subsystem under `framework/physics/` with zero game-specific coupling.

## 1. Module Inventory (`framework/physics/`)

| Module | Primary Types & Entry Points | Responsibilities |
| :--- | :--- | :--- |
| `framework/physics/shapes.sph` | `SpShape2D`, `SpPose2D`, `sp_shape_make_aabb/circle/obb/capsule/polygon`, `sp_shape_poly_add_vertex`, `sp_shape_compute_aabb`, `sp_shape_compute_inertia` | Flat-field collision shape descriptors supporting AABB, Circle, OBB, Capsule, and ConvexPolygon (up to 8 vertices) with moment-of-inertia and world AABB calculation. |
| `framework/physics/spatial_hash.sph` | `SpSpatialHash`, `sp_spatial_hash_create/destroy/clear/insert/query`, `sp_simd_aabb_overlap_4` | Unbounded open-bucket spatial hash supporting negative/positive world coordinates, O(1) stamp-based deduplication, and SIMD 4-AABB overlap testing. |
| `framework/physics/narrowphase.sph` | `SpContactManifold`, `SpBodyShapePair`, `sp_collide_pairs` | Analytical & SAT narrowphase manifold generator (normal, penetration, contact point) across AABB, Circle, OBB, Capsule, and ConvexPolygon pairs. |
| `framework/physics/world.sph` | `SpPhysicsWorld`, `SpRigidBody2D`, `SpBodyId`, `SpRigidBodyDesc`, `sp_phys_world_create/destroy/step`, `sp_phys_set_layer_collision`, `sp_phys_apply_force/impulse/torque` | Generational `SpBodyId` registry, Static/Dynamic/Kinematic bodies, 32-layer collision matrix + mask filtering, sequential-impulse velocity/friction/restitution + Baumgarte position solver, and `SP_EV_COLLISION_*` / `SP_EV_TRIGGER_*` emission via `SpEventBus`. |
| `framework/physics/joints.sph` | `SpJointId`, `SpJointDesc`, `sp_phys_create_joint`, `sp_phys_destroy_joint` | Distance, Revolute (hinge), Spring (Hooke's law + damping), and Fixed (weld) constraint descriptors solved inside `SpPhysicsWorld`. |
| `framework/physics/queries.sph` | `SpRayQuery`, `SpRaycastHit`, `SpPointQuery`, `SpOverlapQuery`, `sp_phys_raycast`, `sp_phys_raycast_all`, `sp_phys_point_query`, `sp_phys_overlap_shape`, `sp_phys_closest_point`, `sp_phys_sweep_aabb`, `sp_phys_ccd_step_body` | Layer-filtered spatial queries and Swept AABB Continuous Collision Detection (CCD) preventing high-speed tunneling. |

## 2. Verification Summary

- `tests/framework/test_physics.sph`: verifies unbounded negative/positive `SpSpatialHash` queries, SIMD 4-AABB overlap masks, OBB/Capsule/ConvexPolygon SAT manifolds, fixed-timestep gravity + resting contact, 32-layer collision matrix filtering, `SpEventBus` collision/trigger Enter/Stay/Exit events, `raycast`/`raycast_all`/`point_query`/`overlap_shape`/`closest_point`, Swept AABB CCD against thin walls, Spring joint solving, generational `SpBodyId` invalidation, and zero heap leaks.

