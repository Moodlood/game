# Phase Three Architecture (`v0.3.0`) — Rendering & Graphics Framework

Phase Three introduces a unified, backend-agnostic 2D rendering pipeline under `framework/gfx/` with automatic `OpenGL` / `SoftwareCanvas` selection, sprite batching & frustum culling, `SpCamera2D`, centralized texture/atlas/shader management, enhanced SIMD lighting (shadow occlusion, normal maps, attenuation curves), and software post-processing effects.

## 1. Module Inventory (`framework/gfx/`)

| Module | Primary Types & Entry Points | Responsibilities |
| :--- | :--- | :--- |
| `framework/gfx/backend.sph` | `SpRenderBackend`, `SpRenderStats`, `SpRenderQuadCmd`, `SpRenderTexQuadCmd`, `SpRenderLineCmd`, `SpRenderCircleCmd`, `SpRenderTextCmd` | Unified 2D rendering interface (`<= 2` GPR args per virtual call for `sphc v0.2.2` ABI safety), blend modes (`Alpha`, `Additive`, `Opaque`), and live batch/draw-call telemetry. |
| `framework/gfx/camera.sph` | `SpCamera2D`, `sp_camera_create`, `sp_camera_follow`, `sp_camera_clamp_bounds`, `sp_camera_add_trauma`, `sp_camera_update`, `sp_camera_world_to_screen`, `sp_camera_screen_to_world`, `sp_camera_view_bounds` | Multi-viewport 2D camera with zoom, rotation, world bounds clamping, smooth damped target following, quadratic trauma screen shake, and conservative frustum AABB calculation. |
| `framework/gfx/texture_manager.sph` | `SpTextureManager`, `SpTextureEntry`, `SpAtlasRegion`, `sp_tex_mgr_create/destroy`, `sp_tex_mgr_create_rgba`, `sp_tex_mgr_register_external`, `sp_tex_mgr_set_sampler`, `sp_tex_mgr_sync_gl` | Central RGBA texture slot registry, Nearest/Linear filtering & Clamp/Repeat wrap modes, memory byte accounting, atlas region descriptors, and lazy `0xAARRGGBB` -> `GL_RGBA` OpenGL texture upload. |
| `framework/gfx/shader.sph` | `SpGlExt`, `SpShaderManager`, `sp_gl_ext_probe`, `sp_shader_validate_source`, `sp_shader_compile`, `sp_shader_use` | Dynamic `wglGetProcAddress` GL 2.0+ extension loader using a W^X `VirtualAlloc`/`VirtualProtect` 1-arg dispatch stub, GLSL source validation, driver compile/link log capture, and program caching. |
| `framework/gfx/sprite_batch.sph` | `SpSprite`, `SpSpriteBatch`, `sp_batch_create/destroy`, `sp_batch_begin`, `sp_batch_submit`, `sp_batch_submit_culled`, `sp_batch_sort`, `sp_batch_flush` | Dynamic draw-command queue with camera frustum AABB culling, `(layer, sort_order, texture_id, blend_mode)` sorting, and consecutive batch flushing. |
| `framework/gfx/canvas_backend.sph` | `SpCanvasBackend` | Software rasterizer `SpRenderBackend` supporting offscreen and windowed `SpCanvas`, camera transform, viewport clipping, additive/alpha blending, and rotated/tinted/pivoted sprites (`sp_sprite_blit_ex`). |
| `framework/gfx/gl_backend.sph` | `SpGLBackend` | Hardware OpenGL `SpRenderBackend` using vertex/UV/color arrays (`glVertexPointer`, `glTexCoordPointer`, `glColorPointer`, `glDrawArrays`) up to 4,096 quads per batch, `glScissor` viewport clipping, and an embedded 5x7 font atlas. |
| `framework/gfx/renderer.sph` | `SpRenderAuto`, `sp_render_auto_create/destroy` | Auto-selecting `SpRenderBackend` that initializes `OpenGL` when requested and WGL context is active, falling back cleanly to `SoftwareCanvas` otherwise. |
| `framework/gfx/lighting.sph` | `SpLight2D`, `SpLight2DEx`, `SpLightmap`, `sp_lightmap_accumulate_simd/scalar`, `sp_lightmap_accumulate_occluded`, `sp_lightmap_accumulate_normal_simd` | SIMD `f32x4` radial lighting + scalar parity fallback, directional/linear/quadratic/smoothstep attenuation, layer masks, `SpTileGrid` raycast shadow occlusion, and SIMD `N · L` normal-map pass. |
| `framework/gfx/post_fx.sph` | `sp_fx_vignette`, `sp_fx_color_grade`, `sp_fx_bloom` | Software post-processing passes (radial vignette, RGB color grading, bright-pass 3x3 box-blur bloom) over `SpCanvas`. |

## 2. Verified `sphc v0.2.2` Codegen Constraints & Mitigations

1. **Class stack allocation & flat backend state**: `new ClassName()` allocates on the caller's stack frame, so returning a `class` from a helper or nesting one `class` inside another yields dangling pointers. `SpCanvasBackend`, `SpGLBackend`, and `SpRenderAuto` hold flat heap-allocated `*SpCanvasBackendState` / `*SpGLBackendState` pointers initialized via `.init(...)` and freed via `.destroy()`.
2. **4-argument Win64 `%r8`/`%r9` clobber & `f32 -> i32` sign-extension**: Evaluating a 4th argument into `%r8` before loading `arg3` can clobber `arg4`, and `cvttss2si` / `*i32` loads zero-extend 32-bit values into 64-bit registers while `cmp` compares 64 bits. Phase 3 keeps helper calls `<= 3` pointer/scalar args (`sp_canvas_plot`, `sp_lightmap_accumulate_occluded`, `sp_lightmap_accumulate_normal_simd`), clamps floats to `>= 0.0` before casting (`sp_light_clamp_min0`), and provides `sp_color_eq` for packed ARGB equality.

## 3. Verification Summary

- `tests/framework/test_gfx.sph`: verifies `SpCamera2D` world/screen round-trips, bounds clamping, and trauma shake decay; `SpTextureManager` accounting; `SpShaderManager` GLSL validation and graceful headless `Unsupported` reporting; `SpSpriteBatch` frustum culling & layer sorting; `SpCanvasBackend` offscreen pixel verification (tinted/rotated/alpha-blended sprites, quads, lines, circles, text); `SpGLBackend` 10-sprite single-draw-call batching; `SpRenderAuto` fallback; SIMD vs scalar lightmap parity (`< 1e-4`); tile-grid shadow occlusion; SIMD normal-map `N · L`; post-FX (`vignette`, `bloom`, `color_grade`); and zero heap leaks.
- `tests/framework/test_gfx_bench.sph`: benchmarks 640x480 SIMD vs scalar lightmap passes (`simd_us=193357`, `scalar_us=135979` in `-O2` 8-pass test) and 4,096-sprite batch sorting (`sort4k_us=5032`) with parity and zero-leak checks.

