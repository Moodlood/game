# SantientPHP 2D Game Framework v1.0.0 API (v0.1.0)

# Module `framework`

*Source:* `framework/framework.sph`

## Functions

### `sph_alloc`

```sph
extern "C" fn sph_alloc(size: i64): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `size` | `i64` | - |

**Returns:** `*void`

### `sph_free`

```sph
extern "C" fn sph_free(ptr: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |

### `sph_alloc_count`

```sph
extern "C" fn sph_alloc_count(): i64
```

**Returns:** `i64`

### `sph_free_count`

```sph
extern "C" fn sph_free_count(): i64
```

**Returns:** `i64`

### `sph_current_bytes`

```sph
extern "C" fn sph_current_bytes(): i64
```

**Returns:** `i64`

### `sph_peak_bytes`

```sph
extern "C" fn sph_peak_bytes(): i64
```

**Returns:** `i64`

### `sph_mem_reset_stats`

```sph
extern "C" fn sph_mem_reset_stats()
```

### `sph_mem_dump_leaks`

```sph
extern "C" fn sph_mem_dump_leaks()
```

### `sph_mem_validate_ptr`

```sph
extern "C" fn sph_mem_validate_ptr(ptr: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |

**Returns:** `i32`

### `sph_panic`

```sph
extern "C" fn sph_panic(msg: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `msg` | `string` | - |

### `sph_process_exit`

```sph
extern "C" fn sph_process_exit(code: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `code` | `i32` | - |

### `sph_string_len`

```sph
extern "C" fn sph_string_len(s: string): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `string` | - |

**Returns:** `i64`

### `sph_string_slice`

```sph
extern "C" fn sph_string_slice(s: string, start: i64, len: i64): string
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `string` | - |
| `start` | `i64` | - |
| `len` | `i64` | - |

**Returns:** `string`

### `sph_string_char_at`

```sph
extern "C" fn sph_string_char_at(s: string, index: i64): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `string` | - |
| `index` | `i64` | - |

**Returns:** `i32`

### `sph_file_exists`

```sph
extern "C" fn sph_file_exists(path: string): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |

**Returns:** `i32`

### `sph_file_read`

```sph
extern "C" fn sph_file_read(path: string): string
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |

**Returns:** `string`

### `sph_file_write`

```sph
extern "C" fn sph_file_write(path: string, content: string): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |
| `content` | `string` | - |

**Returns:** `i32`

### `sph_file_append`

```sph
extern "C" fn sph_file_append(path: string, content: string): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |
| `content` | `string` | - |

**Returns:** `i32`

### `sph_file_delete`

```sph
extern "C" fn sph_file_delete(path: string): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |

**Returns:** `i32`

### `sph_time_millis`

```sph
extern "C" fn sph_time_millis(): i64
```

**Returns:** `i64`

### `sph_time_micros`

```sph
extern "C" fn sph_time_micros(): i64
```

**Returns:** `i64`

### `puts`

```sph
extern "C" fn puts(s: *u8): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*u8` | - |

**Returns:** `i32`

### `fopen`

```sph
extern "C" fn fopen(path: string, mode: string): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |
| `mode` | `string` | - |

**Returns:** `*void`

### `fgets`

```sph
extern "C" fn fgets(buf: *u8, max_count: i32, stream: *void): *u8
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*u8` | - |
| `max_count` | `i32` | - |
| `stream` | `*void` | - |

**Returns:** `*u8`

### `fread`

```sph
extern "C" fn fread(ptr: *void, size: i64, count: i64, stream: *void): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |
| `size` | `i64` | - |
| `count` | `i64` | - |
| `stream` | `*void` | - |

**Returns:** `i64`

### `fwrite`

```sph
extern "C" fn fwrite(ptr: *void, size: i64, count: i64, stream: *void): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |
| `size` | `i64` | - |
| `count` | `i64` | - |
| `stream` | `*void` | - |

**Returns:** `i64`

### `fseek`

```sph
extern "C" fn fseek(stream: *void, offset: i64, origin: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `stream` | `*void` | - |
| `offset` | `i64` | - |
| `origin` | `i32` | - |

**Returns:** `i32`

### `ftell`

```sph
extern "C" fn ftell(stream: *void): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `stream` | `*void` | - |

**Returns:** `i64`

### `fclose`

```sph
extern "C" fn fclose(stream: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `stream` | `*void` | - |

**Returns:** `i32`

### `memcpy`

```sph
extern "C" fn memcpy(dst: *void, src: *void, count: i64): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `dst` | `*void` | - |
| `src` | `*void` | - |
| `count` | `i64` | - |

**Returns:** `*void`

### `memset`

```sph
extern "C" fn memset(dst: *void, val: i32, count: i64): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `dst` | `*void` | - |
| `val` | `i32` | - |
| `count` | `i64` | - |

**Returns:** `*void`

### `sp_byte_get`

```sph
fn sp_byte_get(base: *void, offset: i64): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `base` | `*void` | - |
| `offset` | `i64` | - |

**Returns:** `i32`

### `sp_byte_set`

```sph
fn sp_byte_set(base: *void, offset: i64, val: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `base` | `*void` | - |
| `offset` | `i64` | - |
| `val` | `i32` | - |

### `sp_err_ok`

```sph
fn sp_err_ok(): i32
```

**Returns:** `i32`

### `sp_err_invalid_config`

```sph
fn sp_err_invalid_config(): i32
```

**Returns:** `i32`

### `sp_err_invalid_argument`

```sph
fn sp_err_invalid_argument(): i32
```

**Returns:** `i32`

### `sp_err_not_found`

```sph
fn sp_err_not_found(): i32
```

**Returns:** `i32`

### `sp_err_io_failed`

```sph
fn sp_err_io_failed(): i32
```

**Returns:** `i32`

### `sp_err_platform_failed`

```sph
fn sp_err_platform_failed(): i32
```

**Returns:** `i32`

### `sp_err_render_failed`

```sph
fn sp_err_render_failed(): i32
```

**Returns:** `i32`

### `sp_err_audio_failed`

```sph
fn sp_err_audio_failed(): i32
```

**Returns:** `i32`

### `sp_err_out_of_memory`

```sph
fn sp_err_out_of_memory(): i32
```

**Returns:** `i32`

### `sp_err_capacity_exceeded`

```sph
fn sp_err_capacity_exceeded(): i32
```

**Returns:** `i32`

### `sp_err_unsupported`

```sph
fn sp_err_unsupported(): i32
```

**Returns:** `i32`

### `sp_err_internal`

```sph
fn sp_err_internal(): i32
```

**Returns:** `i32`

### `sp_error_make`

```sph
fn sp_error_make(code: i32, subsystem: string, message: string): SpError
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `code` | `i32` | - |
| `subsystem` | `string` | - |
| `message` | `string` | - |

**Returns:** `SpError`

### `sp_error_code_name`

```sph
fn sp_error_code_name(code: i32): string
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `code` | `i32` | - |

**Returns:** `string`

### `sp_assert`

```sph
fn sp_assert(cond: bool, subsystem: string, message: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cond` | `bool` | - |
| `subsystem` | `string` | - |
| `message` | `string` | - |

### `sp_fmt_create`

```sph
fn sp_fmt_create(capacity: i64): SpFmtBuf
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i64` | - |

**Returns:** `SpFmtBuf`

### `sp_fmt_destroy`

```sph
fn sp_fmt_destroy(&buf: SpFmtBuf)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |

### `sp_fmt_reset`

```sph
fn sp_fmt_reset(&buf: SpFmtBuf)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |

### `sp_fmt_get_u8`

```sph
fn sp_fmt_get_u8(buf: SpFmtBuf, idx: i64): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `idx` | `i64` | - |

**Returns:** `i32`

### `sp_fmt_push_byte`

```sph
fn sp_fmt_push_byte(&buf: SpFmtBuf, byte_val: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `byte_val` | `i32` | - |

### `sp_fmt_append_str`

```sph
fn sp_fmt_append_str(&buf: SpFmtBuf, s: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `s` | `string` | - |

### `sp_fmt_append_buf`

```sph
fn sp_fmt_append_buf(&dst: SpFmtBuf, src: SpFmtBuf)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `dst` | `SpFmtBuf` | - |
| `src` | `SpFmtBuf` | - |

### `sp_fmt_append_i64`

```sph
fn sp_fmt_append_i64(&buf: SpFmtBuf, val: i64)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `val` | `i64` | - |

### `sp_fmt_append_i32`

```sph
fn sp_fmt_append_i32(&buf: SpFmtBuf, val: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `val` | `i32` | - |

### `sp_fmt_append_i32_pad2`

```sph
fn sp_fmt_append_i32_pad2(&buf: SpFmtBuf, val: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `val` | `i32` | - |

### `sp_fmt_append_i32_pad3`

```sph
fn sp_fmt_append_i32_pad3(&buf: SpFmtBuf, val: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `val` | `i32` | - |

### `sp_fmt_append_f32`

```sph
fn sp_fmt_append_f32(&buf: SpFmtBuf, val: f32, decimals: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `val` | `f32` | - |
| `decimals` | `i32` | - |

### `sp_fmt_append_bool`

```sph
fn sp_fmt_append_bool(&buf: SpFmtBuf, val: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `val` | `bool` | - |

### `sp_fmt_print_line`

```sph
fn sp_fmt_print_line(buf: SpFmtBuf)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |

### `sp_fmt_append_file_line`

```sph
fn sp_fmt_append_file_line(buf: SpFmtBuf, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_log_level_debug`

```sph
fn sp_log_level_debug(): i32
```

**Returns:** `i32`

### `sp_log_level_info`

```sph
fn sp_log_level_info(): i32
```

**Returns:** `i32`

### `sp_log_level_warn`

```sph
fn sp_log_level_warn(): i32
```

**Returns:** `i32`

### `sp_log_level_error`

```sph
fn sp_log_level_error(): i32
```

**Returns:** `i32`

### `sp_log_level_fatal`

```sph
fn sp_log_level_fatal(): i32
```

**Returns:** `i32`

### `sp_log_level_tag`

```sph
fn sp_log_level_tag(level: i32): string
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `level` | `i32` | - |

**Returns:** `string`

### `sp_log_create`

```sph
fn sp_log_create(min_level: i32, console_enabled: bool, file_enabled: bool, file_path: string): SpLogger
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `min_level` | `i32` | - |
| `console_enabled` | `bool` | - |
| `file_enabled` | `bool` | - |
| `file_path` | `string` | - |

**Returns:** `SpLogger`

### `sp_log_destroy`

```sph
fn sp_log_destroy(&logger: SpLogger)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |

### `sp_log_begin_line`

```sph
fn sp_log_begin_line(&logger: SpLogger, level: i32, subsystem: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `level` | `i32` | - |
| `subsystem` | `string` | - |

### `sp_log_emit`

```sph
fn sp_log_emit(&logger: SpLogger)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |

### `sp_log_msg`

```sph
fn sp_log_msg(&logger: SpLogger, level: i32, subsystem: string, message: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `level` | `i32` | - |
| `subsystem` | `string` | - |
| `message` | `string` | - |

### `sp_log_buf`

```sph
fn sp_log_buf(&logger: SpLogger, level: i32, subsystem: string, msg_buf: SpFmtBuf)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `level` | `i32` | - |
| `subsystem` | `string` | - |
| `msg_buf` | `SpFmtBuf` | - |

### `sp_log_debug`

```sph
fn sp_log_debug(&logger: SpLogger, subsystem: string, msg: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `subsystem` | `string` | - |
| `msg` | `string` | - |

### `sp_log_info`

```sph
fn sp_log_info(&logger: SpLogger, subsystem: string, msg: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `subsystem` | `string` | - |
| `msg` | `string` | - |

### `sp_log_warn`

```sph
fn sp_log_warn(&logger: SpLogger, subsystem: string, msg: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `subsystem` | `string` | - |
| `msg` | `string` | - |

### `sp_log_error`

```sph
fn sp_log_error(&logger: SpLogger, subsystem: string, msg: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `subsystem` | `string` | - |
| `msg` | `string` | - |

### `sp_log_fatal`

```sph
fn sp_log_fatal(&logger: SpLogger, subsystem: string, msg: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `subsystem` | `string` | - |
| `msg` | `string` | - |

### `sp_log_sp_error`

```sph
fn sp_log_sp_error(&logger: SpLogger, err: SpError)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `logger` | `SpLogger` | - |
| `err` | `SpError` | - |

### `sp_renderer_auto`

```sph
fn sp_renderer_auto(): i32
```

**Returns:** `i32`

### `sp_renderer_software_canvas`

```sph
fn sp_renderer_software_canvas(): i32
```

**Returns:** `i32`

### `sp_renderer_opengl`

```sph
fn sp_renderer_opengl(): i32
```

**Returns:** `i32`

### `sp_config_default`

```sph
fn sp_config_default(): SpEngineConfig
```

**Returns:** `SpEngineConfig`

### `sp_config_check`

```sph
fn sp_config_check(cfg: SpEngineConfig, &out_err: SpError): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cfg` | `SpEngineConfig` | - |
| `out_err` | `SpError` | - |

**Returns:** `bool`

### `sp_config_validate`

```sph
fn sp_config_validate(cfg: SpEngineConfig): Result<bool, SpError>
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cfg` | `SpEngineConfig` | - |

**Returns:** `Result<bool, SpError>`

### `sinf`

```sph
extern "C" fn sinf(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `cosf`

```sph
extern "C" fn cosf(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `tanf`

```sph
extern "C" fn tanf(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `atan2f`

```sph
extern "C" fn atan2f(y: f32, x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `y` | `f32` | - |
| `x` | `f32` | - |

**Returns:** `f32`

### `sqrtf`

```sph
extern "C" fn sqrtf(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `powf`

```sph
extern "C" fn powf(base: f32, exp: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `base` | `f32` | - |
| `exp` | `f32` | - |

**Returns:** `f32`

### `floorf`

```sph
extern "C" fn floorf(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `ceilf`

```sph
extern "C" fn ceilf(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `fmodf`

```sph
extern "C" fn fmodf(x: f32, y: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |

**Returns:** `f32`

### `sp_pi`

```sph
fn sp_pi(): f32
```

**Returns:** `f32`

### `sp_tau`

```sph
fn sp_tau(): f32
```

**Returns:** `f32`

### `sp_half_pi`

```sph
fn sp_half_pi(): f32
```

**Returns:** `f32`

### `sp_epsilon`

```sph
fn sp_epsilon(): f32
```

**Returns:** `f32`

### `sp_sin`

```sph
fn sp_sin(rad: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rad` | `f32` | - |

**Returns:** `f32`

### `sp_cos`

```sph
fn sp_cos(rad: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rad` | `f32` | - |

**Returns:** `f32`

### `sp_tan`

```sph
fn sp_tan(rad: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rad` | `f32` | - |

**Returns:** `f32`

### `sp_atan2`

```sph
fn sp_atan2(y: f32, x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `y` | `f32` | - |
| `x` | `f32` | - |

**Returns:** `f32`

### `sp_sqrt`

```sph
fn sp_sqrt(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `sp_pow`

```sph
fn sp_pow(base: f32, exp: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `base` | `f32` | - |
| `exp` | `f32` | - |

**Returns:** `f32`

### `sp_floor`

```sph
fn sp_floor(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `sp_ceil`

```sph
fn sp_ceil(x: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |

**Returns:** `f32`

### `sp_fmod`

```sph
fn sp_fmod(x: f32, y: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |

**Returns:** `f32`

### `sp_min_f32`

```sph
fn sp_min_f32(a: f32, b: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `f32` | - |
| `b` | `f32` | - |

**Returns:** `f32`

### `sp_max_f32`

```sph
fn sp_max_f32(a: f32, b: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `f32` | - |
| `b` | `f32` | - |

**Returns:** `f32`

### `sp_clamp_f32`

```sph
fn sp_clamp_f32(v: f32, lo: f32, hi: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `f32` | - |
| `lo` | `f32` | - |
| `hi` | `f32` | - |

**Returns:** `f32`

### `sp_clamp01`

```sph
fn sp_clamp01(v: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `f32` | - |

**Returns:** `f32`

### `sp_abs_f32`

```sph
fn sp_abs_f32(v: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `f32` | - |

**Returns:** `f32`

### `sp_sign_f32`

```sph
fn sp_sign_f32(v: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `f32` | - |

**Returns:** `f32`

### `sp_min_i32`

```sph
fn sp_min_i32(a: i32, b: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `i32` | - |
| `b` | `i32` | - |

**Returns:** `i32`

### `sp_max_i32`

```sph
fn sp_max_i32(a: i32, b: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `i32` | - |
| `b` | `i32` | - |

**Returns:** `i32`

### `sp_clamp_i32`

```sph
fn sp_clamp_i32(v: i32, lo: i32, hi: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `i32` | - |
| `lo` | `i32` | - |
| `hi` | `i32` | - |

**Returns:** `i32`

### `sp_abs_i32`

```sph
fn sp_abs_i32(v: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `i32` | - |

**Returns:** `i32`

### `sp_lerp`

```sph
fn sp_lerp(a: f32, b: f32, t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `f32` | - |
| `b` | `f32` | - |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_inv_lerp`

```sph
fn sp_inv_lerp(a: f32, b: f32, v: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `f32` | - |
| `b` | `f32` | - |
| `v` | `f32` | - |

**Returns:** `f32`

### `sp_remap`

```sph
fn sp_remap(in_min: f32, in_max: f32, out_min: f32, out_max: f32, v: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `in_min` | `f32` | - |
| `in_max` | `f32` | - |
| `out_min` | `f32` | - |
| `out_max` | `f32` | - |
| `v` | `f32` | - |

**Returns:** `f32`

### `sp_move_towards`

```sph
fn sp_move_towards(cur: f32, target: f32, max_delta: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cur` | `f32` | - |
| `target` | `f32` | - |
| `max_delta` | `f32` | - |

**Returns:** `f32`

### `sp_approx_eq`

```sph
fn sp_approx_eq(a: f32, b: f32, eps: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `f32` | - |
| `b` | `f32` | - |
| `eps` | `f32` | - |

**Returns:** `bool`

### `sp_deg_to_rad`

```sph
fn sp_deg_to_rad(deg: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `deg` | `f32` | - |

**Returns:** `f32`

### `sp_rad_to_deg`

```sph
fn sp_rad_to_deg(rad: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rad` | `f32` | - |

**Returns:** `f32`

### `sp_wrap_angle`

```sph
fn sp_wrap_angle(rad: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rad` | `f32` | - |

**Returns:** `f32`

### `sp_angle_diff`

```sph
fn sp_angle_diff(from: f32, to: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `from` | `f32` | - |
| `to` | `f32` | - |

**Returns:** `f32`

### `sp_simd_detect`

```sph
fn sp_simd_detect(): SpSimdCaps
```

**Returns:** `SpSimdCaps`

### `sp_simd_euler_step_4`

```sph
fn sp_simd_euler_step_4(pos: f32x4, vel: f32x4, dt: f32): f32x4
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pos` | `f32x4` | - |
| `vel` | `f32x4` | - |
| `dt` | `f32` | - |

**Returns:** `f32x4`

### `sp_scalar_euler_step_4`

```sph
fn sp_scalar_euler_step_4(px: *f32, vx: *f32, count: i32, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `px` | `*f32` | - |
| `vx` | `*f32` | - |
| `count` | `i32` | - |
| `dt` | `f32` | - |

### `sp_simd_batch_euler`

```sph
fn sp_simd_batch_euler(pos: *f32, vel: *f32, count: i32, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pos` | `*f32` | - |
| `vel` | `*f32` | - |
| `count` | `i32` | - |
| `dt` | `f32` | - |

### `sp_simd_dist_sq_2d`

```sph
fn sp_simd_dist_sq_2d(x1: f32, y1: f32, x2: f32, y2: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x1` | `f32` | - |
| `y1` | `f32` | - |
| `x2` | `f32` | - |
| `y2` | `f32` | - |

**Returns:** `f32`

### `sp_simd_bounds_inside_rect`

```sph
fn sp_simd_bounds_inside_rect(box_min_x: f32, box_min_y: f32, box_max_x: f32, box_max_y: f32, view_min_x: f32, view_min_y: f32, view_max_x: f32, view_max_y: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `box_min_x` | `f32` | - |
| `box_min_y` | `f32` | - |
| `box_max_x` | `f32` | - |
| `box_max_y` | `f32` | - |
| `view_min_x` | `f32` | - |
| `view_min_y` | `f32` | - |
| `view_max_x` | `f32` | - |
| `view_max_y` | `f32` | - |

**Returns:** `bool`

### `sp_simd_lerp_color_4`

```sph
fn sp_simd_lerp_color_4(r1: f32, g1: f32, b1: f32, a1: f32, r2: f32, g2: f32, b2: f32, a2: f32, t: f32): f32x4
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r1` | `f32` | - |
| `g1` | `f32` | - |
| `b1` | `f32` | - |
| `a1` | `f32` | - |
| `r2` | `f32` | - |
| `g2` | `f32` | - |
| `b2` | `f32` | - |
| `a2` | `f32` | - |
| `t` | `f32` | - |

**Returns:** `f32x4`

### `sp_simd_light_attenuation_4px`

```sph
fn sp_simd_light_attenuation_4px(px_vec: f32x4, py: f32, lx: f32, ly: f32, radius: f32, intensity: f32): f32x4
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `px_vec` | `f32x4` | - |
| `py` | `f32` | - |
| `lx` | `f32` | - |
| `ly` | `f32` | - |
| `radius` | `f32` | - |
| `intensity` | `f32` | - |

**Returns:** `f32x4`

### `sp_scalar_light_attenuation_1px`

```sph
fn sp_scalar_light_attenuation_1px(px: f32, py: f32, lx: f32, ly: f32, radius: f32, intensity: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `px` | `f32` | - |
| `py` | `f32` | - |
| `lx` | `f32` | - |
| `ly` | `f32` | - |
| `radius` | `f32` | - |
| `intensity` | `f32` | - |

**Returns:** `f32`

### `sp_vec2`

```sph
fn sp_vec2(x: f32, y: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |

**Returns:** `SpVec2`

### `sp_vec2_zero`

```sph
fn sp_vec2_zero(): SpVec2
```

**Returns:** `SpVec2`

### `sp_vec2_one`

```sph
fn sp_vec2_one(): SpVec2
```

**Returns:** `SpVec2`

### `sp_vec2_add`

```sph
fn sp_vec2_add(a: SpVec2, b: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2_sub`

```sph
fn sp_vec2_sub(a: SpVec2, b: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2_mul`

```sph
fn sp_vec2_mul(a: SpVec2, b: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2_scale`

```sph
fn sp_vec2_scale(v: SpVec2, s: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |
| `s` | `f32` | - |

**Returns:** `SpVec2`

### `sp_vec2_neg`

```sph
fn sp_vec2_neg(v: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2_dot`

```sph
fn sp_vec2_dot(a: SpVec2, b: SpVec2): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `f32`

### `sp_vec2_cross`

```sph
fn sp_vec2_cross(a: SpVec2, b: SpVec2): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `f32`

### `sp_vec2_len_sq`

```sph
fn sp_vec2_len_sq(v: SpVec2): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |

**Returns:** `f32`

### `sp_vec2_len`

```sph
fn sp_vec2_len(v: SpVec2): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |

**Returns:** `f32`

### `sp_vec2_normalize`

```sph
fn sp_vec2_normalize(v: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2_dist_sq`

```sph
fn sp_vec2_dist_sq(a: SpVec2, b: SpVec2): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `f32`

### `sp_vec2_dist`

```sph
fn sp_vec2_dist(a: SpVec2, b: SpVec2): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `f32`

### `sp_vec2_angle`

```sph
fn sp_vec2_angle(v: SpVec2): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |

**Returns:** `f32`

### `sp_vec2_angle_between`

```sph
fn sp_vec2_angle_between(a: SpVec2, b: SpVec2): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `f32`

### `sp_vec2_from_angle`

```sph
fn sp_vec2_from_angle(rad: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rad` | `f32` | - |

**Returns:** `SpVec2`

### `sp_vec2_rotate`

```sph
fn sp_vec2_rotate(v: SpVec2, rad: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |
| `rad` | `f32` | - |

**Returns:** `SpVec2`

### `sp_vec2_lerp`

```sph
fn sp_vec2_lerp(a: SpVec2, b: SpVec2, t: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |
| `t` | `f32` | - |

**Returns:** `SpVec2`

### `sp_vec2_perp`

```sph
fn sp_vec2_perp(v: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2_reflect`

```sph
fn sp_vec2_reflect(v: SpVec2, normal: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec2` | - |
| `normal` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2_min`

```sph
fn sp_vec2_min(a: SpVec2, b: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2_max`

```sph
fn sp_vec2_max(a: SpVec2, b: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2` | - |
| `b` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_vec2i`

```sph
fn sp_vec2i(x: i32, y: i32): SpVec2i
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `i32` | - |
| `y` | `i32` | - |

**Returns:** `SpVec2i`

### `sp_vec2i_add`

```sph
fn sp_vec2i_add(a: SpVec2i, b: SpVec2i): SpVec2i
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2i` | - |
| `b` | `SpVec2i` | - |

**Returns:** `SpVec2i`

### `sp_vec2i_sub`

```sph
fn sp_vec2i_sub(a: SpVec2i, b: SpVec2i): SpVec2i
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec2i` | - |
| `b` | `SpVec2i` | - |

**Returns:** `SpVec2i`

### `sp_vec3`

```sph
fn sp_vec3(x: f32, y: f32, z: f32): SpVec3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `z` | `f32` | - |

**Returns:** `SpVec3`

### `sp_vec3_zero`

```sph
fn sp_vec3_zero(): SpVec3
```

**Returns:** `SpVec3`

### `sp_vec3_add`

```sph
fn sp_vec3_add(a: SpVec3, b: SpVec3): SpVec3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec3` | - |
| `b` | `SpVec3` | - |

**Returns:** `SpVec3`

### `sp_vec3_sub`

```sph
fn sp_vec3_sub(a: SpVec3, b: SpVec3): SpVec3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec3` | - |
| `b` | `SpVec3` | - |

**Returns:** `SpVec3`

### `sp_vec3_scale`

```sph
fn sp_vec3_scale(v: SpVec3, s: f32): SpVec3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec3` | - |
| `s` | `f32` | - |

**Returns:** `SpVec3`

### `sp_vec3_dot`

```sph
fn sp_vec3_dot(a: SpVec3, b: SpVec3): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec3` | - |
| `b` | `SpVec3` | - |

**Returns:** `f32`

### `sp_vec3_cross`

```sph
fn sp_vec3_cross(a: SpVec3, b: SpVec3): SpVec3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpVec3` | - |
| `b` | `SpVec3` | - |

**Returns:** `SpVec3`

### `sp_vec3_len_sq`

```sph
fn sp_vec3_len_sq(v: SpVec3): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec3` | - |

**Returns:** `f32`

### `sp_vec3_len`

```sph
fn sp_vec3_len(v: SpVec3): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec3` | - |

**Returns:** `f32`

### `sp_vec3_normalize`

```sph
fn sp_vec3_normalize(v: SpVec3): SpVec3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `SpVec3` | - |

**Returns:** `SpVec3`

### `sp_rect`

```sph
fn sp_rect(x: f32, y: f32, w: f32, h: f32): SpRect
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |

**Returns:** `SpRect`

### `sp_recti`

```sph
fn sp_recti(x: i32, y: i32, w: i32, h: i32): SpRecti
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |

**Returns:** `SpRecti`

### `sp_rect_contains`

```sph
fn sp_rect_contains(r: SpRect, px: f32, py: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `SpRect` | - |
| `px` | `f32` | - |
| `py` | `f32` | - |

**Returns:** `bool`

### `sp_rect_intersects`

```sph
fn sp_rect_intersects(a: SpRect, b: SpRect): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpRect` | - |
| `b` | `SpRect` | - |

**Returns:** `bool`

### `sp_rect_to_bounds`

```sph
fn sp_rect_to_bounds(r: SpRect): SpBounds
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `SpRect` | - |

**Returns:** `SpBounds`

### `sp_bounds`

```sph
fn sp_bounds(min_x: f32, min_y: f32, max_x: f32, max_y: f32): SpBounds
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `min_x` | `f32` | - |
| `min_y` | `f32` | - |
| `max_x` | `f32` | - |
| `max_y` | `f32` | - |

**Returns:** `SpBounds`

### `sp_bounds_from_rect`

```sph
fn sp_bounds_from_rect(x: f32, y: f32, w: f32, h: f32): SpBounds
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |

**Returns:** `SpBounds`

### `sp_bounds_center`

```sph
fn sp_bounds_center(b: SpBounds): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpBounds` | - |

**Returns:** `SpVec2`

### `sp_bounds_intersects`

```sph
fn sp_bounds_intersects(a: SpBounds, b: SpBounds): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpBounds` | - |
| `b` | `SpBounds` | - |

**Returns:** `bool`

### `sp_bounds_contains_point`

```sph
fn sp_bounds_contains_point(b: SpBounds, px: f32, py: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpBounds` | - |
| `px` | `f32` | - |
| `py` | `f32` | - |

**Returns:** `bool`

### `sp_bounds_union`

```sph
fn sp_bounds_union(a: SpBounds, b: SpBounds): SpBounds
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpBounds` | - |
| `b` | `SpBounds` | - |

**Returns:** `SpBounds`

### `sp_bounds_expand`

```sph
fn sp_bounds_expand(b: SpBounds, pad: f32): SpBounds
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpBounds` | - |
| `pad` | `f32` | - |

**Returns:** `SpBounds`

### `sp_bounds_closest_point`

```sph
fn sp_bounds_closest_point(b: SpBounds, px: f32, py: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpBounds` | - |
| `px` | `f32` | - |
| `py` | `f32` | - |

**Returns:** `SpVec2`

### `sp_circle`

```sph
fn sp_circle(x: f32, y: f32, radius: f32): SpCircle
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `radius` | `f32` | - |

**Returns:** `SpCircle`

### `sp_circle_contains_point`

```sph
fn sp_circle_contains_point(c: SpCircle, px: f32, py: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `c` | `SpCircle` | - |
| `px` | `f32` | - |
| `py` | `f32` | - |

**Returns:** `bool`

### `sp_circle_intersects`

```sph
fn sp_circle_intersects(a: SpCircle, b: SpCircle): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpCircle` | - |
| `b` | `SpCircle` | - |

**Returns:** `bool`

### `sp_circle_intersects_bounds`

```sph
fn sp_circle_intersects_bounds(c: SpCircle, b: SpBounds): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `c` | `SpCircle` | - |
| `b` | `SpBounds` | - |

**Returns:** `bool`

### `sp_segment`

```sph
fn sp_segment(ax: f32, ay: f32, bx: f32, by: f32): SpSegment
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ax` | `f32` | - |
| `ay` | `f32` | - |
| `bx` | `f32` | - |
| `by` | `f32` | - |

**Returns:** `SpSegment`

### `sp_segment_length`

```sph
fn sp_segment_length(s: SpSegment): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `SpSegment` | - |

**Returns:** `f32`

### `sp_segment_closest_point`

```sph
fn sp_segment_closest_point(s: SpSegment, px: f32, py: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `SpSegment` | - |
| `px` | `f32` | - |
| `py` | `f32` | - |

**Returns:** `SpVec2`

### `sp_segment_distance_to_point`

```sph
fn sp_segment_distance_to_point(s: SpSegment, px: f32, py: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `SpSegment` | - |
| `px` | `f32` | - |
| `py` | `f32` | - |

**Returns:** `f32`

### `sp_segment_intersects_segment`

```sph
fn sp_segment_intersects_segment(s1: SpSegment, s2: SpSegment): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s1` | `SpSegment` | - |
| `s2` | `SpSegment` | - |

**Returns:** `bool`

### `sp_segment_intersects_circle`

```sph
fn sp_segment_intersects_circle(s: SpSegment, c: SpCircle): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `SpSegment` | - |
| `c` | `SpCircle` | - |

**Returns:** `bool`

### `QueryPerformanceCounter`

```sph
extern "C" fn QueryPerformanceCounter(lpPerformanceCount: *i64): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpPerformanceCount` | `*i64` | - |

**Returns:** `i32`

### `QueryPerformanceFrequency`

```sph
extern "C" fn QueryPerformanceFrequency(lpFrequency: *i64): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpFrequency` | `*i64` | - |

**Returns:** `i32`

### `Sleep`

```sph
extern "C" fn Sleep(dwMilliseconds: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `dwMilliseconds` | `i32` | - |

### `AttachConsole`

```sph
extern "C" fn AttachConsole(dwProcessId: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `dwProcessId` | `i32` | - |

**Returns:** `i32`

### `GetAsyncKeyState`

```sph
extern "C" fn GetAsyncKeyState(vKey: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `vKey` | `i32` | - |

**Returns:** `i32`

### `GetCursorPos`

```sph
extern "C" fn GetCursorPos(lpPoint: *SpVec2i): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpPoint` | `*SpVec2i` | - |

**Returns:** `i32`

### `ScreenToClient`

```sph
extern "C" fn ScreenToClient(hwnd: *void, lpPoint: *SpVec2i): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `lpPoint` | `*SpVec2i` | - |

**Returns:** `i32`

### `GetClientRect`

```sph
extern "C" fn GetClientRect(hwnd: *void, lpRect: *SpRecti): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `lpRect` | `*SpRecti` | - |

**Returns:** `i32`

### `LoadLibraryA`

```sph
extern "C" fn LoadLibraryA(lpLibFileName: string): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpLibFileName` | `string` | - |

**Returns:** `*void`

### `FreeLibrary`

```sph
extern "C" fn FreeLibrary(hLibModule: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hLibModule` | `*void` | - |

**Returns:** `i32`

### `GetProcAddress`

```sph
extern "C" fn GetProcAddress(hModule: *void, lpProcName: string): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hModule` | `*void` | - |
| `lpProcName` | `string` | - |

**Returns:** `*void`

### `VirtualAlloc`

```sph
extern "C" fn VirtualAlloc(lpAddress: *void, dwSize: i64, flAllocationType: i32, flProtect: i32): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpAddress` | `*void` | - |
| `dwSize` | `i64` | - |
| `flAllocationType` | `i32` | - |
| `flProtect` | `i32` | - |

**Returns:** `*void`

### `VirtualProtect`

```sph
extern "C" fn VirtualProtect(lpAddress: *void, dwSize: i64, flNewProtect: i32, lpflOldProtect: *i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpAddress` | `*void` | - |
| `dwSize` | `i64` | - |
| `flNewProtect` | `i32` | - |
| `lpflOldProtect` | `*i32` | - |

**Returns:** `i32`

### `VirtualFree`

```sph
extern "C" fn VirtualFree(lpAddress: *void, dwSize: i64, dwFreeType: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpAddress` | `*void` | - |
| `dwSize` | `i64` | - |
| `dwFreeType` | `i32` | - |

**Returns:** `i32`

### `GetFileAttributesExA`

```sph
extern "C" fn GetFileAttributesExA(lpFileName: string, fInfoLevelId: i32, lpFileInformation: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpFileName` | `string` | - |
| `fInfoLevelId` | `i32` | - |
| `lpFileInformation` | `*void` | - |

**Returns:** `i32`

### `MoveFileExA`

```sph
extern "C" fn MoveFileExA(lpExistingFileName: string, lpNewFileName: string, dwFlags: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpExistingFileName` | `string` | - |
| `lpNewFileName` | `string` | - |
| `dwFlags` | `i32` | - |

**Returns:** `i32`

### `SetUnhandledExceptionFilter`

```sph
extern "C" fn SetUnhandledExceptionFilter(lpTopLevelExceptionFilter: *void): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpTopLevelExceptionFilter` | `*void` | - |

**Returns:** `*void`

### `sph_gui_window_create`

```sph
extern "C" fn sph_gui_window_create(title: string, width: i32, height: i32): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `title` | `string` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |

**Returns:** `*void`

### `sph_gui_window_show`

```sph
extern "C" fn sph_gui_window_show(hwnd: *void, show: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `show` | `i32` | - |

### `sph_gui_window_set_title`

```sph
extern "C" fn sph_gui_window_set_title(hwnd: *void, title: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `title` | `string` | - |

### `sph_gui_window_get_size`

```sph
extern "C" fn sph_gui_window_get_size(hwnd: *void, out_w: *i32, out_h: *i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `out_w` | `*i32` | - |
| `out_h` | `*i32` | - |

### `sph_gui_window_set_size`

```sph
extern "C" fn sph_gui_window_set_size(hwnd: *void, width: i32, height: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |

### `sph_gui_window_close`

```sph
extern "C" fn sph_gui_window_close(hwnd: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |

### `sph_gui_window_is_open`

```sph
extern "C" fn sph_gui_window_is_open(hwnd: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |

**Returns:** `i32`

### `sph_gui_window_destroy`

```sph
extern "C" fn sph_gui_window_destroy(hwnd: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |

### `sph_gui_window_toggle_fullscreen`

```sph
extern "C" fn sph_gui_window_toggle_fullscreen(hwnd: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |

### `sph_gui_pump_events`

```sph
extern "C" fn sph_gui_pump_events(): i32
```

**Returns:** `i32`

### `sph_gui_quit`

```sph
extern "C" fn sph_gui_quit()
```

### `sph_gui_messagebox`

```sph
extern "C" fn sph_gui_messagebox(parent: *void, text: string, title: string, utype: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `parent` | `*void` | - |
| `text` | `string` | - |
| `title` | `string` | - |
| `utype` | `i32` | - |

**Returns:** `i32`

### `sph_canvas_create`

```sph
extern "C" fn sph_canvas_create(hwnd: *void, width: i32, height: i32): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |

**Returns:** `*void`

### `sph_canvas_destroy`

```sph
extern "C" fn sph_canvas_destroy(canvas: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*void` | - |

### `sph_canvas_get_pixels`

```sph
extern "C" fn sph_canvas_get_pixels(canvas: *void): *i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*void` | - |

**Returns:** `*i32`

### `sph_canvas_clear`

```sph
extern "C" fn sph_canvas_clear(canvas: *void, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*void` | - |
| `color` | `i32` | - |

### `sph_canvas_fill_rect`

```sph
extern "C" fn sph_canvas_fill_rect(canvas: *void, x: i32, y: i32, w: i32, h: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*void` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |
| `color` | `i32` | - |

### `sph_canvas_draw_rect`

```sph
extern "C" fn sph_canvas_draw_rect(canvas: *void, x: i32, y: i32, w: i32, h: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*void` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |
| `color` | `i32` | - |

### `sph_canvas_present`

```sph
extern "C" fn sph_canvas_present(canvas: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*void` | - |

### `sph_canvas_map_mouse`

```sph
extern "C" fn sph_canvas_map_mouse(canvas: *void, client_x: i32, client_y: i32, out_x: *i32, out_y: *i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*void` | - |
| `client_x` | `i32` | - |
| `client_y` | `i32` | - |
| `out_x` | `*i32` | - |
| `out_y` | `*i32` | - |

### `sph_gl_context_create`

```sph
extern "C" fn sph_gl_context_create(hwnd: *void): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |

**Returns:** `*void`

### `sph_gl_swap_buffers`

```sph
extern "C" fn sph_gl_swap_buffers(hwnd: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |

### `sph_gl_make_current`

```sph
extern "C" fn sph_gl_make_current(hwnd: *void, ctx: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `ctx` | `*void` | - |

### `wglGetProcAddress`

```sph
extern "C" fn wglGetProcAddress(lpszProc: string): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lpszProc` | `string` | - |

**Returns:** `*void`

### `glClearColor`

```sph
extern "C" fn glClearColor(r: f32, g: f32, b: f32, a: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `f32` | - |
| `g` | `f32` | - |
| `b` | `f32` | - |
| `a` | `f32` | - |

### `glClear`

```sph
extern "C" fn glClear(mask: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mask` | `i32` | - |

### `glViewport`

```sph
extern "C" fn glViewport(x: i32, y: i32, width: i32, height: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |

### `glScissor`

```sph
extern "C" fn glScissor(x: i32, y: i32, width: i32, height: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |

### `glMatrixMode`

```sph
extern "C" fn glMatrixMode(mode: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mode` | `i32` | - |

### `glLoadIdentity`

```sph
extern "C" fn glLoadIdentity()
```

### `glPushMatrix`

```sph
extern "C" fn glPushMatrix()
```

### `glPopMatrix`

```sph
extern "C" fn glPopMatrix()
```

### `glTranslatef`

```sph
extern "C" fn glTranslatef(x: f32, y: f32, z: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `z` | `f32` | - |

### `glRotatef`

```sph
extern "C" fn glRotatef(angle: f32, x: f32, y: f32, z: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `angle` | `f32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `z` | `f32` | - |

### `glScalef`

```sph
extern "C" fn glScalef(x: f32, y: f32, z: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `z` | `f32` | - |

### `glOrtho`

```sph
extern "C" fn glOrtho(left: f64, right: f64, bottom: f64, top: f64, nearVal: f64, farVal: f64)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `left` | `f64` | - |
| `right` | `f64` | - |
| `bottom` | `f64` | - |
| `top` | `f64` | - |
| `nearVal` | `f64` | - |
| `farVal` | `f64` | - |

### `glBegin`

```sph
extern "C" fn glBegin(mode: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mode` | `i32` | - |

### `glEnd`

```sph
extern "C" fn glEnd()
```

### `glVertex2f`

```sph
extern "C" fn glVertex2f(x: f32, y: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |

### `glTexCoord2f`

```sph
extern "C" fn glTexCoord2f(s: f32, t: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `f32` | - |
| `t` | `f32` | - |

### `glColor4f`

```sph
extern "C" fn glColor4f(r: f32, g: f32, b: f32, a: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `f32` | - |
| `g` | `f32` | - |
| `b` | `f32` | - |
| `a` | `f32` | - |

### `glColor4ub`

```sph
extern "C" fn glColor4ub(r: u8, g: u8, b: u8, a: u8)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `u8` | - |
| `g` | `u8` | - |
| `b` | `u8` | - |
| `a` | `u8` | - |

### `glEnable`

```sph
extern "C" fn glEnable(cap: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cap` | `i32` | - |

### `glDisable`

```sph
extern "C" fn glDisable(cap: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cap` | `i32` | - |

### `glBlendFunc`

```sph
extern "C" fn glBlendFunc(sfactor: i32, dfactor: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sfactor` | `i32` | - |
| `dfactor` | `i32` | - |

### `glGenTextures`

```sph
extern "C" fn glGenTextures(n: i32, textures: *i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `n` | `i32` | - |
| `textures` | `*i32` | - |

### `glDeleteTextures`

```sph
extern "C" fn glDeleteTextures(n: i32, textures: *i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `n` | `i32` | - |
| `textures` | `*i32` | - |

### `glBindTexture`

```sph
extern "C" fn glBindTexture(target: i32, texture: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `target` | `i32` | - |
| `texture` | `i32` | - |

### `glTexParameteri`

```sph
extern "C" fn glTexParameteri(target: i32, pname: i32, param: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `target` | `i32` | - |
| `pname` | `i32` | - |
| `param` | `i32` | - |

### `glTexImage2D`

```sph
extern "C" fn glTexImage2D(target: i32, level: i32, internalformat: i32, width: i32, height: i32, border: i32, format: i32, typ: i32, pixels: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `target` | `i32` | - |
| `level` | `i32` | - |
| `internalformat` | `i32` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `border` | `i32` | - |
| `format` | `i32` | - |
| `typ` | `i32` | - |
| `pixels` | `*void` | - |

### `glTexSubImage2D`

```sph
extern "C" fn glTexSubImage2D(target: i32, level: i32, xoffset: i32, yoffset: i32, width: i32, height: i32, format: i32, typ: i32, pixels: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `target` | `i32` | - |
| `level` | `i32` | - |
| `xoffset` | `i32` | - |
| `yoffset` | `i32` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `format` | `i32` | - |
| `typ` | `i32` | - |
| `pixels` | `*void` | - |

### `glPixelStorei`

```sph
extern "C" fn glPixelStorei(pname: i32, param: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pname` | `i32` | - |
| `param` | `i32` | - |

### `glEnableClientState`

```sph
extern "C" fn glEnableClientState(array: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `array` | `i32` | - |

### `glDisableClientState`

```sph
extern "C" fn glDisableClientState(array: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `array` | `i32` | - |

### `glVertexPointer`

```sph
extern "C" fn glVertexPointer(size: i32, typ: i32, stride: i32, pointer: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `size` | `i32` | - |
| `typ` | `i32` | - |
| `stride` | `i32` | - |
| `pointer` | `*void` | - |

### `glTexCoordPointer`

```sph
extern "C" fn glTexCoordPointer(size: i32, typ: i32, stride: i32, pointer: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `size` | `i32` | - |
| `typ` | `i32` | - |
| `stride` | `i32` | - |
| `pointer` | `*void` | - |

### `glColorPointer`

```sph
extern "C" fn glColorPointer(size: i32, typ: i32, stride: i32, pointer: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `size` | `i32` | - |
| `typ` | `i32` | - |
| `stride` | `i32` | - |
| `pointer` | `*void` | - |

### `glDrawArrays`

```sph
extern "C" fn glDrawArrays(mode: i32, first: i32, count: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mode` | `i32` | - |
| `first` | `i32` | - |
| `count` | `i32` | - |

### `glGetError`

```sph
extern "C" fn glGetError(): i32
```

**Returns:** `i32`

### `glGetIntegerv`

```sph
extern "C" fn glGetIntegerv(pname: i32, data: *i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pname` | `i32` | - |
| `data` | `*i32` | - |

### `glGetString`

```sph
extern "C" fn glGetString(name: i32): *u8
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `name` | `i32` | - |

**Returns:** `*u8`

### `glFlush`

```sph
extern "C" fn glFlush()
```

### `glFinish`

```sph
extern "C" fn glFinish()
```

### `sph_audio_init`

```sph
extern "C" fn sph_audio_init()
```

### `sph_audio_shutdown`

```sph
extern "C" fn sph_audio_shutdown()
```

### `sph_audio_play_sfx`

```sph
extern "C" fn sph_audio_play_sfx(sfx_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sfx_id` | `i32` | - |

### `sph_audio_set_bgm`

```sph
extern "C" fn sph_audio_set_bgm(track_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `track_id` | `i32` | - |

### `sph_audio_set_volume`

```sph
extern "C" fn sph_audio_set_volume(vol: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `vol` | `f32` | - |

### `sph_audio_toggle_mute`

```sph
extern "C" fn sph_audio_toggle_mute()
```

### `waveOutOpen`

```sph
extern "C" fn waveOutOpen(phwo: *void, uDeviceID: i32, pwfx: *void, dwCallback: *void, dwInstance: *void, fdwOpen: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `phwo` | `*void` | - |
| `uDeviceID` | `i32` | - |
| `pwfx` | `*void` | - |
| `dwCallback` | `*void` | - |
| `dwInstance` | `*void` | - |
| `fdwOpen` | `i32` | - |

**Returns:** `i32`

### `waveOutPrepareHeader`

```sph
extern "C" fn waveOutPrepareHeader(hwo: *void, pwh: *void, cbwh: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwo` | `*void` | - |
| `pwh` | `*void` | - |
| `cbwh` | `i32` | - |

**Returns:** `i32`

### `waveOutUnprepareHeader`

```sph
extern "C" fn waveOutUnprepareHeader(hwo: *void, pwh: *void, cbwh: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwo` | `*void` | - |
| `pwh` | `*void` | - |
| `cbwh` | `i32` | - |

**Returns:** `i32`

### `waveOutWrite`

```sph
extern "C" fn waveOutWrite(hwo: *void, pwh: *void, cbwh: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwo` | `*void` | - |
| `pwh` | `*void` | - |
| `cbwh` | `i32` | - |

**Returns:** `i32`

### `waveOutReset`

```sph
extern "C" fn waveOutReset(hwo: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwo` | `*void` | - |

**Returns:** `i32`

### `waveOutClose`

```sph
extern "C" fn waveOutClose(hwo: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwo` | `*void` | - |

**Returns:** `i32`

### `joyGetPosEx`

```sph
extern "C" fn joyGetPosEx(uJoyID: i32, pji: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `uJoyID` | `i32` | - |
| `pji` | `*void` | - |

**Returns:** `i32`

### `sp_clock_create`

```sph
fn sp_clock_create(): SpClock
```

**Returns:** `SpClock`

### `sp_clock_now_ticks`

```sph
fn sp_clock_now_ticks(): i64
```

**Returns:** `i64`

### `sp_clock_ticks_to_ms`

```sph
fn sp_clock_ticks_to_ms(clock: SpClock, delta_ticks: i64): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `clock` | `SpClock` | - |
| `delta_ticks` | `i64` | - |

**Returns:** `f32`

### `sp_clock_tick`

```sph
fn sp_clock_tick(&clock: SpClock, max_dt: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `clock` | `SpClock` | - |
| `max_dt` | `f32` | - |

**Returns:** `f32`

### `sp_sleep_ms`

```sph
fn sp_sleep_ms(ms: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ms` | `i32` | - |

### `sp_attach_parent_console`

```sph
fn sp_attach_parent_console()
```

### `sp_window_create_null`

```sph
fn sp_window_create_null(): SpWindow
```

**Returns:** `SpWindow`

### `sp_window_create`

```sph
fn sp_window_create(title: string, width: i32, height: i32, fullscreen: bool): SpWindow
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `title` | `string` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `fullscreen` | `bool` | - |

**Returns:** `SpWindow`

### `sp_window_is_valid`

```sph
fn sp_window_is_valid(win: SpWindow): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `win` | `SpWindow` | - |

**Returns:** `bool`

### `sp_window_set_title`

```sph
fn sp_window_set_title(win: SpWindow, title: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `win` | `SpWindow` | - |
| `title` | `string` | - |

### `sp_window_pump`

```sph
fn sp_window_pump(&win: SpWindow): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `win` | `SpWindow` | - |

**Returns:** `bool`

### `sp_window_close`

```sph
fn sp_window_close(&win: SpWindow)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `win` | `SpWindow` | - |

### `sp_window_toggle_fullscreen`

```sph
fn sp_window_toggle_fullscreen(&win: SpWindow)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `win` | `SpWindow` | - |

### `sp_window_get_mouse_client`

```sph
fn sp_window_get_mouse_client(win: SpWindow): SpVec2i
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `win` | `SpWindow` | - |

**Returns:** `SpVec2i`

### `sp_window_show_dialog`

```sph
fn sp_window_show_dialog(win: SpWindow, message: string, title: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `win` | `SpWindow` | - |
| `message` | `string` | - |
| `title` | `string` | - |

### `sp_key_lbutton`

```sph
fn sp_key_lbutton(): i32
```

**Returns:** `i32`

### `sp_key_rbutton`

```sph
fn sp_key_rbutton(): i32
```

**Returns:** `i32`

### `sp_key_mbutton`

```sph
fn sp_key_mbutton(): i32
```

**Returns:** `i32`

### `sp_key_tab`

```sph
fn sp_key_tab(): i32
```

**Returns:** `i32`

### `sp_key_enter`

```sph
fn sp_key_enter(): i32
```

**Returns:** `i32`

### `sp_key_shift`

```sph
fn sp_key_shift(): i32
```

**Returns:** `i32`

### `sp_key_ctrl`

```sph
fn sp_key_ctrl(): i32
```

**Returns:** `i32`

### `sp_key_alt`

```sph
fn sp_key_alt(): i32
```

**Returns:** `i32`

### `sp_key_escape`

```sph
fn sp_key_escape(): i32
```

**Returns:** `i32`

### `sp_key_space`

```sph
fn sp_key_space(): i32
```

**Returns:** `i32`

### `sp_key_left`

```sph
fn sp_key_left(): i32
```

**Returns:** `i32`

### `sp_key_up`

```sph
fn sp_key_up(): i32
```

**Returns:** `i32`

### `sp_key_right`

```sph
fn sp_key_right(): i32
```

**Returns:** `i32`

### `sp_key_down`

```sph
fn sp_key_down(): i32
```

**Returns:** `i32`

### `sp_key_0`

```sph
fn sp_key_0(): i32
```

**Returns:** `i32`

### `sp_key_1`

```sph
fn sp_key_1(): i32
```

**Returns:** `i32`

### `sp_key_2`

```sph
fn sp_key_2(): i32
```

**Returns:** `i32`

### `sp_key_3`

```sph
fn sp_key_3(): i32
```

**Returns:** `i32`

### `sp_key_4`

```sph
fn sp_key_4(): i32
```

**Returns:** `i32`

### `sp_key_5`

```sph
fn sp_key_5(): i32
```

**Returns:** `i32`

### `sp_key_6`

```sph
fn sp_key_6(): i32
```

**Returns:** `i32`

### `sp_key_7`

```sph
fn sp_key_7(): i32
```

**Returns:** `i32`

### `sp_key_8`

```sph
fn sp_key_8(): i32
```

**Returns:** `i32`

### `sp_key_9`

```sph
fn sp_key_9(): i32
```

**Returns:** `i32`

### `sp_key_a`

```sph
fn sp_key_a(): i32
```

**Returns:** `i32`

### `sp_key_d`

```sph
fn sp_key_d(): i32
```

**Returns:** `i32`

### `sp_key_e`

```sph
fn sp_key_e(): i32
```

**Returns:** `i32`

### `sp_key_l`

```sph
fn sp_key_l(): i32
```

**Returns:** `i32`

### `sp_key_m`

```sph
fn sp_key_m(): i32
```

**Returns:** `i32`

### `sp_key_r`

```sph
fn sp_key_r(): i32
```

**Returns:** `i32`

### `sp_key_s`

```sph
fn sp_key_s(): i32
```

**Returns:** `i32`

### `sp_key_w`

```sph
fn sp_key_w(): i32
```

**Returns:** `i32`

### `sp_key_y`

```sph
fn sp_key_y(): i32
```

**Returns:** `i32`

### `sp_key_z`

```sph
fn sp_key_z(): i32
```

**Returns:** `i32`

### `sp_key_f5`

```sph
fn sp_key_f5(): i32
```

**Returns:** `i32`

### `sp_key_f11`

```sph
fn sp_key_f11(): i32
```

**Returns:** `i32`

### `sp_raw_input_create`

```sph
fn sp_raw_input_create(): SpRawInput
```

**Returns:** `SpRawInput`

### `sp_raw_key_poll_os`

```sph
fn sp_raw_key_poll_os(vk: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `vk` | `i32` | - |

**Returns:** `bool`

### `sp_raw_bit_check`

```sph
fn sp_raw_bit_check(w0: i64, w1: i64, w2: i64, w3: i64, vk: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w0` | `i64` | - |
| `w1` | `i64` | - |
| `w2` | `i64` | - |
| `w3` | `i64` | - |
| `vk` | `i32` | - |

**Returns:** `bool`

### `sp_raw_input_poll`

```sph
fn sp_raw_input_poll(&inp: SpRawInput, win: SpWindow, canvas_handle: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `inp` | `SpRawInput` | - |
| `win` | `SpWindow` | - |
| `canvas_handle` | `*void` | - |

### `sp_raw_is_down`

```sph
fn sp_raw_is_down(inp: SpRawInput, vk: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `inp` | `SpRawInput` | - |
| `vk` | `i32` | - |

**Returns:** `bool`

### `sp_raw_was_down`

```sph
fn sp_raw_was_down(inp: SpRawInput, vk: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `inp` | `SpRawInput` | - |
| `vk` | `i32` | - |

**Returns:** `bool`

### `sp_raw_just_pressed`

```sph
fn sp_raw_just_pressed(inp: SpRawInput, vk: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `inp` | `SpRawInput` | - |
| `vk` | `i32` | - |

**Returns:** `bool`

### `sp_raw_just_released`

```sph
fn sp_raw_just_released(inp: SpRawInput, vk: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `inp` | `SpRawInput` | - |
| `vk` | `i32` | - |

**Returns:** `bool`

### `sp_color`

```sph
fn sp_color(r: i32, g: i32, b: i32, a: i32): SpColor
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `i32` | - |
| `g` | `i32` | - |
| `b` | `i32` | - |
| `a` | `i32` | - |

**Returns:** `SpColor`

### `sp_color_rgb`

```sph
fn sp_color_rgb(r: i32, g: i32, b: i32): SpColor
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `i32` | - |
| `g` | `i32` | - |
| `b` | `i32` | - |

**Returns:** `SpColor`

### `sp_colorf`

```sph
fn sp_colorf(r: f32, g: f32, b: f32, a: f32): SpColorF
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `f32` | - |
| `g` | `f32` | - |
| `b` | `f32` | - |
| `a` | `f32` | - |

**Returns:** `SpColorF`

### `sp_color_to_u32`

```sph
fn sp_color_to_u32(c: SpColor): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `c` | `SpColor` | - |

**Returns:** `i32`

### `sp_u32_to_color`

```sph
fn sp_u32_to_color(u: i32): SpColor
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `u` | `i32` | - |

**Returns:** `SpColor`

### `sp_color_to_f`

```sph
fn sp_color_to_f(c: SpColor): SpColorF
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `c` | `SpColor` | - |

**Returns:** `SpColorF`

### `sp_colorf_to_color`

```sph
fn sp_colorf_to_color(c: SpColorF): SpColor
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `c` | `SpColorF` | - |

**Returns:** `SpColor`

### `sp_color_lerp`

```sph
fn sp_color_lerp(a: SpColor, b: SpColor, t: f32): SpColor
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpColor` | - |
| `b` | `SpColor` | - |
| `t` | `f32` | - |

**Returns:** `SpColor`

### `sp_color_with_alpha`

```sph
fn sp_color_with_alpha(u32_col: i32, alpha: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `u32_col` | `i32` | - |
| `alpha` | `i32` | - |

**Returns:** `i32`

### `sp_color_multiply`

```sph
fn sp_color_multiply(a: SpColor, b: SpColor): SpColor
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpColor` | - |
| `b` | `SpColor` | - |

**Returns:** `SpColor`

### `sp_color_eq`

```sph
fn sp_color_eq(a: i32, b: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `i32` | - |
| `b` | `i32` | - |

**Returns:** `bool`

### `sp_col_transparent`

```sph
fn sp_col_transparent(): i32
```

**Returns:** `i32`

### `sp_col_white`

```sph
fn sp_col_white(): i32
```

**Returns:** `i32`

### `sp_col_black`

```sph
fn sp_col_black(): i32
```

**Returns:** `i32`

### `sp_col_red`

```sph
fn sp_col_red(): i32
```

**Returns:** `i32`

### `sp_col_green`

```sph
fn sp_col_green(): i32
```

**Returns:** `i32`

### `sp_col_blue`

```sph
fn sp_col_blue(): i32
```

**Returns:** `i32`

### `sp_col_yellow`

```sph
fn sp_col_yellow(): i32
```

**Returns:** `i32`

### `sp_col_cyan`

```sph
fn sp_col_cyan(): i32
```

**Returns:** `i32`

### `sp_col_magenta`

```sph
fn sp_col_magenta(): i32
```

**Returns:** `i32`

### `sp_col_orange`

```sph
fn sp_col_orange(): i32
```

**Returns:** `i32`

### `sp_col_purple`

```sph
fn sp_col_purple(): i32
```

**Returns:** `i32`

### `sp_col_dark_gray`

```sph
fn sp_col_dark_gray(): i32
```

**Returns:** `i32`

### `sp_col_mid_gray`

```sph
fn sp_col_mid_gray(): i32
```

**Returns:** `i32`

### `sp_col_light_gray`

```sph
fn sp_col_light_gray(): i32
```

**Returns:** `i32`

### `sp_canvas_create_null`

```sph
fn sp_canvas_create_null(): SpCanvas
```

**Returns:** `SpCanvas`

### `sp_canvas_create`

```sph
fn sp_canvas_create(hwnd: *void, width: i32, height: i32): SpCanvas
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |

**Returns:** `SpCanvas`

### `sp_canvas_create_offscreen`

```sph
fn sp_canvas_create_offscreen(width: i32, height: i32): SpCanvas
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `width` | `i32` | - |
| `height` | `i32` | - |

**Returns:** `SpCanvas`

### `sp_canvas_from_ptr`

```sph
fn sp_canvas_from_ptr(p: *SpCanvas): SpCanvas
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpCanvas` | - |

**Returns:** `SpCanvas`

### `sp_canvas_destroy`

```sph
fn sp_canvas_destroy(&ce: SpCanvas)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |

### `sp_canvas_clear`

```sph
fn sp_canvas_clear(ce: SpCanvas, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `color` | `i32` | - |

### `sp_canvas_set_pixel`

```sph
fn sp_canvas_set_pixel(ce: SpCanvas, x: i32, y: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `color` | `i32` | - |

### `sp_canvas_plot`

```sph
fn sp_canvas_plot(ce: *SpCanvas, pos: *SpVec2i, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `*SpCanvas` | - |
| `pos` | `*SpVec2i` | - |
| `color` | `i32` | - |

### `sp_canvas_get_pixel`

```sph
fn sp_canvas_get_pixel(ce: SpCanvas, x: i32, y: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |

**Returns:** `i32`

### `sp_canvas_blend_pixel`

```sph
fn sp_canvas_blend_pixel(ce: SpCanvas, x: i32, y: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `color` | `i32` | - |

### `sp_canvas_add_pixel`

```sph
fn sp_canvas_add_pixel(ce: SpCanvas, x: i32, y: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `color` | `i32` | - |

### `sp_canvas_present`

```sph
fn sp_canvas_present(ce: SpCanvas)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |

### `sp_canvas_fill_rect`

```sph
fn sp_canvas_fill_rect(ce: SpCanvas, x: i32, y: i32, w: i32, h: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |
| `color` | `i32` | - |

### `sp_canvas_draw_rect`

```sph
fn sp_canvas_draw_rect(ce: SpCanvas, x: i32, y: i32, w: i32, h: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |
| `color` | `i32` | - |

### `sp_canvas_draw_line`

```sph
fn sp_canvas_draw_line(ce: SpCanvas, x0: i32, y0: i32, x1: i32, y1: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x0` | `i32` | - |
| `y0` | `i32` | - |
| `x1` | `i32` | - |
| `y1` | `i32` | - |
| `color` | `i32` | - |

### `sp_canvas_draw_circle`

```sph
fn sp_canvas_draw_circle(ce: SpCanvas, cx: i32, cy: i32, r: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `cx` | `i32` | - |
| `cy` | `i32` | - |
| `r` | `i32` | - |
| `color` | `i32` | - |

### `sp_canvas_fill_circle`

```sph
fn sp_canvas_fill_circle(ce: SpCanvas, cx: i32, cy: i32, r: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `cx` | `i32` | - |
| `cy` | `i32` | - |
| `r` | `i32` | - |
| `color` | `i32` | - |

### `sp_font_glyph_row`

```sph
fn sp_font_glyph_row(c: i32, row: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `c` | `i32` | - |
| `row` | `i32` | - |

**Returns:** `i32`

### `sp_canvas_draw_char`

```sph
fn sp_canvas_draw_char(ce: SpCanvas, x: i32, y: i32, ascii: i32, color: i32, scale: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `ascii` | `i32` | - |
| `color` | `i32` | - |
| `scale` | `i32` | - |

### `sp_canvas_draw_text`

```sph
fn sp_canvas_draw_text(ce: SpCanvas, x: i32, y: i32, text: string, color: i32, scale: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `text` | `string` | - |
| `color` | `i32` | - |
| `scale` | `i32` | - |

### `sp_canvas_draw_fmt_buf`

```sph
fn sp_canvas_draw_fmt_buf(ce: SpCanvas, x: i32, y: i32, buf: SpFmtBuf, color: i32, scale: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `buf` | `SpFmtBuf` | - |
| `color` | `i32` | - |
| `scale` | `i32` | - |

### `sp_gl_create_null`

```sph
fn sp_gl_create_null(): SpGLContext
```

**Returns:** `SpGLContext`

### `sp_gl_create`

```sph
fn sp_gl_create(hwnd: *void, width: i32, height: i32): SpGLContext
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |

**Returns:** `SpGLContext`

### `sp_gl_begin_frame`

```sph
fn sp_gl_begin_frame(gl: SpGLContext, bg: SpColor)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `gl` | `SpGLContext` | - |
| `bg` | `SpColor` | - |

### `sp_gl_draw_rect`

```sph
fn sp_gl_draw_rect(gl: SpGLContext, x: f32, y: f32, w: f32, h: f32, color: SpColor)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `gl` | `SpGLContext` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |
| `color` | `SpColor` | - |

### `sp_gl_draw_line`

```sph
fn sp_gl_draw_line(gl: SpGLContext, x0: f32, y0: f32, x1: f32, y1: f32, color: SpColor)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `gl` | `SpGLContext` | - |
| `x0` | `f32` | - |
| `y0` | `f32` | - |
| `x1` | `f32` | - |
| `y1` | `f32` | - |
| `color` | `SpColor` | - |

### `sp_gl_end_frame`

```sph
fn sp_gl_end_frame(gl: SpGLContext)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `gl` | `SpGLContext` | - |

### `sp_texture_create`

```sph
fn sp_texture_create(width: i32, height: i32): SpTexture
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `width` | `i32` | - |
| `height` | `i32` | - |

**Returns:** `SpTexture`

### `sp_texture_destroy`

```sph
fn sp_texture_destroy(&tex: SpTexture)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex` | `SpTexture` | - |

### `sp_texture_clear`

```sph
fn sp_texture_clear(tex: SpTexture, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex` | `SpTexture` | - |
| `color` | `i32` | - |

### `sp_texture_set_pixel`

```sph
fn sp_texture_set_pixel(tex: SpTexture, x: i32, y: i32, color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex` | `SpTexture` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `color` | `i32` | - |

### `sp_texture_get_pixel`

```sph
fn sp_texture_get_pixel(tex: SpTexture, x: i32, y: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex` | `SpTexture` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |

**Returns:** `i32`

### `sp_sprite_blit`

```sph
fn sp_sprite_blit(ce: SpCanvas, tex: SpTexture, src_x: i32, src_y: i32, src_w: i32, src_h: i32, dst_x: i32, dst_y: i32, flip_x: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `tex` | `SpTexture` | - |
| `src_x` | `i32` | - |
| `src_y` | `i32` | - |
| `src_w` | `i32` | - |
| `src_h` | `i32` | - |
| `dst_x` | `i32` | - |
| `dst_y` | `i32` | - |
| `flip_x` | `bool` | - |

### `sp_sprite_blit_scaled`

```sph
fn sp_sprite_blit_scaled(ce: SpCanvas, tex: SpTexture, src_x: i32, src_y: i32, src_w: i32, src_h: i32, dst_x: i32, dst_y: i32, dst_w: i32, dst_h: i32, flip_x: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `tex` | `SpTexture` | - |
| `src_x` | `i32` | - |
| `src_y` | `i32` | - |
| `src_w` | `i32` | - |
| `src_h` | `i32` | - |
| `dst_x` | `i32` | - |
| `dst_y` | `i32` | - |
| `dst_w` | `i32` | - |
| `dst_h` | `i32` | - |
| `flip_x` | `bool` | - |

### `sp_tex_modulate_argb`

```sph
fn sp_tex_modulate_argb(px: i32, tint: i32, opacity_255: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `px` | `i32` | - |
| `tint` | `i32` | - |
| `opacity_255` | `i32` | - |

**Returns:** `i32`

### `sp_sprite_blit_ex`

```sph
fn sp_sprite_blit_ex(ce: SpCanvas, tex: SpTexture, src_x: i32, src_y: i32, src_w: i32, src_h: i32, dst_x: f32, dst_y: f32, dst_w: f32, dst_h: f32, pivot_x: f32, pivot_y: f32, rot_rad: f32, tint: i32, opacity: f32, flip_x: bool, flip_y: bool, blend_mode: i32, clip_x: i32, clip_y: i32, clip_w: i32, clip_h: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `tex` | `SpTexture` | - |
| `src_x` | `i32` | - |
| `src_y` | `i32` | - |
| `src_w` | `i32` | - |
| `src_h` | `i32` | - |
| `dst_x` | `f32` | - |
| `dst_y` | `f32` | - |
| `dst_w` | `f32` | - |
| `dst_h` | `f32` | - |
| `pivot_x` | `f32` | - |
| `pivot_y` | `f32` | - |
| `rot_rad` | `f32` | - |
| `tint` | `i32` | - |
| `opacity` | `f32` | - |
| `flip_x` | `bool` | - |
| `flip_y` | `bool` | - |
| `blend_mode` | `i32` | - |
| `clip_x` | `i32` | - |
| `clip_y` | `i32` | - |
| `clip_w` | `i32` | - |
| `clip_h` | `i32` | - |

### `sp_tex_filter_nearest`

```sph
fn sp_tex_filter_nearest(): i32
```

**Returns:** `i32`

### `sp_tex_filter_linear`

```sph
fn sp_tex_filter_linear(): i32
```

**Returns:** `i32`

### `sp_tex_wrap_clamp`

```sph
fn sp_tex_wrap_clamp(): i32
```

**Returns:** `i32`

### `sp_tex_wrap_repeat`

```sph
fn sp_tex_wrap_repeat(): i32
```

**Returns:** `i32`

### `sp_atlas_region`

```sph
fn sp_atlas_region(tex_id: i32, x: i32, y: i32, w: i32, h: i32, px: f32, py: f32): SpAtlasRegion
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex_id` | `i32` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |
| `px` | `f32` | - |
| `py` | `f32` | - |

**Returns:** `SpAtlasRegion`

### `sp_tex_mgr_create`

```sph
fn sp_tex_mgr_create(capacity: i32): SpTextureManager
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |

**Returns:** `SpTextureManager`

### `sp_tex_mgr_entry_free_gl`

```sph
fn sp_tex_mgr_entry_free_gl(ep: *SpTextureEntry)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ep` | `*SpTextureEntry` | - |

### `sp_tex_mgr_destroy`

```sph
fn sp_tex_mgr_destroy(&mgr: SpTextureManager)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |

### `sp_tex_mgr_find_free_slot`

```sph
fn sp_tex_mgr_find_free_slot(mgr: SpTextureManager): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |

**Returns:** `i32`

### `sp_tex_mgr_get`

```sph
fn sp_tex_mgr_get(mgr: SpTextureManager, tex_id: i32): *SpTextureEntry
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex_id` | `i32` | - |

**Returns:** `*SpTextureEntry`

### `sp_tex_mgr_create_rgba`

```sph
fn sp_tex_mgr_create_rgba(&mgr: SpTextureManager, width: i32, height: i32, filter: i32, wrap: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `filter` | `i32` | - |
| `wrap` | `i32` | - |

**Returns:** `i32`

### `sp_tex_mgr_register_external`

```sph
fn sp_tex_mgr_register_external(&mgr: SpTextureManager, tex: SpTexture, filter: i32, wrap: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex` | `SpTexture` | - |
| `filter` | `i32` | - |
| `wrap` | `i32` | - |

**Returns:** `i32`

### `sp_tex_mgr_release_ptr`

```sph
fn sp_tex_mgr_release_ptr(mgr: *SpTextureManager, tex_id: i32, release_gl: bool): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |
| `tex_id` | `i32` | - |
| `release_gl` | `bool` | - |

**Returns:** `bool`

### `sp_tex_mgr_release`

```sph
fn sp_tex_mgr_release(&mgr: SpTextureManager, tex_id: i32, release_gl: bool): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex_id` | `i32` | - |
| `release_gl` | `bool` | - |

**Returns:** `bool`

### `sp_tex_mgr_set_pixel`

```sph
fn sp_tex_mgr_set_pixel(mgr: SpTextureManager, tex_id: i32, x: i32, y: i32, argb: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex_id` | `i32` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `argb` | `i32` | - |

### `sp_tex_mgr_fill`

```sph
fn sp_tex_mgr_fill(mgr: SpTextureManager, tex_id: i32, argb: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex_id` | `i32` | - |
| `argb` | `i32` | - |

### `sp_tex_mgr_set_sampler`

```sph
fn sp_tex_mgr_set_sampler(mgr: SpTextureManager, tex_id: i32, filter: i32, wrap: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex_id` | `i32` | - |
| `filter` | `i32` | - |
| `wrap` | `i32` | - |

### `sp_tex_mgr_mark_dirty`

```sph
fn sp_tex_mgr_mark_dirty(mgr: SpTextureManager, tex_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex_id` | `i32` | - |

### `sp_tex_convert_argb_to_gl_rgba`

```sph
fn sp_tex_convert_argb_to_gl_rgba(src: *i32, dst: *i32, pixel_count: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `src` | `*i32` | - |
| `dst` | `*i32` | - |
| `pixel_count` | `i32` | - |

### `sp_tex_mgr_sync_gl`

```sph
fn sp_tex_mgr_sync_gl(mgr: SpTextureManager, tex_id: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex_id` | `i32` | - |

**Returns:** `i32`

### `sp_tex_mgr_as_texture`

```sph
fn sp_tex_mgr_as_texture(mgr: SpTextureManager, tex_id: i32): SpTexture
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpTextureManager` | - |
| `tex_id` | `i32` | - |

**Returns:** `SpTexture`

### `sp_tex_mgr_get_p`

```sph
fn sp_tex_mgr_get_p(mgr: *SpTextureManager, tex_id: i32): *SpTextureEntry
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |
| `tex_id` | `i32` | - |

**Returns:** `*SpTextureEntry`

### `sp_tex_mgr_as_texture_p`

```sph
fn sp_tex_mgr_as_texture_p(mgr: *SpTextureManager, tex_id: i32): SpTexture
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |
| `tex_id` | `i32` | - |

**Returns:** `SpTexture`

### `sp_tex_mgr_create_rgba_p`

```sph
fn sp_tex_mgr_create_rgba_p(mgr: *SpTextureManager, width: i32, height: i32, filter: i32, wrap: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `filter` | `i32` | - |
| `wrap` | `i32` | - |

**Returns:** `i32`

### `sp_tex_mgr_set_pixel_p`

```sph
fn sp_tex_mgr_set_pixel_p(mgr: *SpTextureManager, tex_id: i32, x: i32, y: i32, argb: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |
| `tex_id` | `i32` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `argb` | `i32` | - |

### `sp_tex_mgr_sync_gl_p`

```sph
fn sp_tex_mgr_sync_gl_p(mgr: *SpTextureManager, tex_id: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |
| `tex_id` | `i32` | - |

**Returns:** `i32`

### `sp_audio_compat_init`

```sph
fn sp_audio_compat_init(volume: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `volume` | `f32` | - |

### `sp_audio_compat_shutdown`

```sph
fn sp_audio_compat_shutdown()
```

### `sp_audio_compat_play_sfx`

```sph
fn sp_audio_compat_play_sfx(sfx_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sfx_id` | `i32` | - |

### `sp_audio_compat_set_bgm`

```sph
fn sp_audio_compat_set_bgm(track_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `track_id` | `i32` | - |

### `sp_audio_compat_set_volume`

```sph
fn sp_audio_compat_set_volume(vol: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `vol` | `f32` | - |

### `sp_audio_compat_toggle_mute`

```sph
fn sp_audio_compat_toggle_mute()
```

### `sp_engine_context_null`

```sph
fn sp_engine_context_null(): SpEngineContext
```

**Returns:** `SpEngineContext`

### `sp_engine_init`

```sph
fn sp_engine_init(cfg: SpEngineConfig, &out_ctx: SpEngineContext, &out_err: SpError): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cfg` | `SpEngineConfig` | - |
| `out_ctx` | `SpEngineContext` | - |
| `out_err` | `SpError` | - |

**Returns:** `bool`

### `sp_engine_init_unchecked`

```sph
fn sp_engine_init_unchecked(cfg: SpEngineConfig): SpEngineContext
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cfg` | `SpEngineConfig` | - |

**Returns:** `SpEngineContext`

### `sp_engine_request_quit`

```sph
fn sp_engine_request_quit(&ctx: SpEngineContext, exit_code: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `SpEngineContext` | - |
| `exit_code` | `i32` | - |

### `sp_engine_step`

```sph
fn sp_engine_step(&ctx: SpEngineContext, app: SpGameApp, override_dt: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `SpEngineContext` | - |
| `app` | `SpGameApp` | - |
| `override_dt` | `f32` | - |

**Returns:** `bool`

### `sp_engine_shutdown`

```sph
fn sp_engine_shutdown(&ctx: SpEngineContext)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `SpEngineContext` | - |

### `sp_engine_run`

```sph
fn sp_engine_run(cfg: SpEngineConfig, app: SpGameApp): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cfg` | `SpEngineConfig` | - |
| `app` | `SpGameApp` | - |

**Returns:** `i32`

### `sp_arena_create`

```sph
fn sp_arena_create(capacity_bytes: i64): *SpFrameArena
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity_bytes` | `i64` | - |

**Returns:** `*SpFrameArena`

### `sp_arena_destroy`

```sph
fn sp_arena_destroy(a: *SpFrameArena)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `*SpFrameArena` | - |

### `sp_arena_alloc`

```sph
fn sp_arena_alloc(a: *SpFrameArena, bytes: i64, align: i64): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `*SpFrameArena` | - |
| `bytes` | `i64` | - |
| `align` | `i64` | - |

**Returns:** `*void`

### `sp_arena_reset`

```sph
fn sp_arena_reset(a: *SpFrameArena)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `*SpFrameArena` | - |

### `sp_blkpool_create`

```sph
fn sp_blkpool_create(block_size: i64, capacity: i32): *SpBlockPool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `block_size` | `i64` | - |
| `capacity` | `i32` | - |

**Returns:** `*SpBlockPool`

### `sp_blkpool_destroy`

```sph
fn sp_blkpool_destroy(p: *SpBlockPool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpBlockPool` | - |

### `sp_blkpool_alloc`

```sph
fn sp_blkpool_alloc(p: *SpBlockPool): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpBlockPool` | - |

**Returns:** `*void`

### `sp_blkpool_free`

```sph
fn sp_blkpool_free(p: *SpBlockPool, ptr: *void): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpBlockPool` | - |
| `ptr` | `*void` | - |

**Returns:** `bool`

### `sp_jobs_create`

```sph
fn sp_jobs_create(capacity: i32): *SpJobSystem
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |

**Returns:** `*SpJobSystem`

### `sp_jobs_destroy`

```sph
fn sp_jobs_destroy(js: *SpJobSystem)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `js` | `*SpJobSystem` | - |

### `sp_jobs_reset`

```sph
fn sp_jobs_reset(js: *SpJobSystem)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `js` | `*SpJobSystem` | - |

### `sp_jobs_dispatch`

```sph
fn sp_jobs_dispatch(js: *SpJobSystem, task: SpJobTask, arg: i32, dep_handle: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `js` | `*SpJobSystem` | - |
| `task` | `SpJobTask` | - |
| `arg` | `i32` | - |
| `dep_handle` | `i32` | - |

**Returns:** `i32`

### `sp_jobs_is_done`

```sph
fn sp_jobs_is_done(js: *SpJobSystem, handle: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `js` | `*SpJobSystem` | - |
| `handle` | `i32` | - |

**Returns:** `bool`

### `sp_prof_create`

```sph
fn sp_prof_create(): *SpProfiler
```

**Returns:** `*SpProfiler`

### `sp_prof_destroy`

```sph
fn sp_prof_destroy(p: *SpProfiler)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpProfiler` | - |

### `sp_prof_now_ticks`

```sph
fn sp_prof_now_ticks(): i64
```

**Returns:** `i64`

### `sp_prof_begin_frame`

```sph
fn sp_prof_begin_frame(p: *SpProfiler)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpProfiler` | - |

### `sp_prof_end_frame`

```sph
fn sp_prof_end_frame(p: *SpProfiler): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpProfiler` | - |

**Returns:** `f32`

### `sp_prof_begin_zone`

```sph
fn sp_prof_begin_zone(p: *SpProfiler, zone_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpProfiler` | - |
| `zone_id` | `i32` | - |

### `sp_prof_end_zone`

```sph
fn sp_prof_end_zone(p: *SpProfiler, zone_id: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpProfiler` | - |
| `zone_id` | `i32` | - |

**Returns:** `f32`

### `sp_prof_avg_frame_ms`

```sph
fn sp_prof_avg_frame_ms(p: *SpProfiler): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpProfiler` | - |

**Returns:** `f32`

### `sp_prof_set_counters`

```sph
fn sp_prof_set_counters(p: *SpProfiler, draw_calls: i32, entities: i32, jobs: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpProfiler` | - |
| `draw_calls` | `i32` | - |
| `entities` | `i32` | - |
| `jobs` | `i32` | - |

### `sp_crash_handler_proc`

```sph
fn sp_crash_handler_proc(exc_info: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `exc_info` | `*void` | - |

**Returns:** `i32`

### `sp_crash_install_handler`

```sph
fn sp_crash_install_handler()
```

### `sp_crash_write_report`

```sph
fn sp_crash_write_report(path: string, subsystem: string, msg: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |
| `subsystem` | `string` | - |
| `msg` | `string` | - |

**Returns:** `bool`

### `sp_transform_identity`

```sph
fn sp_transform_identity(): SpTransform2D
```

**Returns:** `SpTransform2D`

### `sp_transform_make`

```sph
fn sp_transform_make(x: f32, y: f32, rot: f32, sx: f32, sy: f32): SpTransform2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `rot` | `f32` | - |
| `sx` | `f32` | - |
| `sy` | `f32` | - |

**Returns:** `SpTransform2D`

### `sp_mat3_identity`

```sph
fn sp_mat3_identity(): SpMat3
```

**Returns:** `SpMat3`

### `sp_mat3_translation`

```sph
fn sp_mat3_translation(tx: f32, ty: f32): SpMat3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tx` | `f32` | - |
| `ty` | `f32` | - |

**Returns:** `SpMat3`

### `sp_mat3_rotation`

```sph
fn sp_mat3_rotation(rad: f32): SpMat3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rad` | `f32` | - |

**Returns:** `SpMat3`

### `sp_mat3_scale`

```sph
fn sp_mat3_scale(sx: f32, sy: f32): SpMat3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sx` | `f32` | - |
| `sy` | `f32` | - |

**Returns:** `SpMat3`

### `sp_mat3_from_trs`

```sph
fn sp_mat3_from_trs(pos: SpVec2, rot_rad: f32, scale: SpVec2): SpMat3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pos` | `SpVec2` | - |
| `rot_rad` | `f32` | - |
| `scale` | `SpVec2` | - |

**Returns:** `SpMat3`

### `sp_mat3_from_transform`

```sph
fn sp_mat3_from_transform(t: SpTransform2D): SpMat3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `SpTransform2D` | - |

**Returns:** `SpMat3`

### `sp_mat3_mul`

```sph
fn sp_mat3_mul(a: SpMat3, b: SpMat3): SpMat3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpMat3` | - |
| `b` | `SpMat3` | - |

**Returns:** `SpMat3`

### `sp_mat3_transform_point`

```sph
fn sp_mat3_transform_point(mat: SpMat3, pt: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mat` | `SpMat3` | - |
| `pt` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_mat3_transform_vec`

```sph
fn sp_mat3_transform_vec(mat: SpMat3, v: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mat` | `SpMat3` | - |
| `v` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_mat3_inverse`

```sph
fn sp_mat3_inverse(mat: SpMat3): SpMat3
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mat` | `SpMat3` | - |

**Returns:** `SpMat3`

### `sp_ease_linear`

```sph
fn sp_ease_linear(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_quad_in`

```sph
fn sp_ease_quad_in(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_quad_out`

```sph
fn sp_ease_quad_out(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_quad_in_out`

```sph
fn sp_ease_quad_in_out(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_cubic_in`

```sph
fn sp_ease_cubic_in(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_cubic_out`

```sph
fn sp_ease_cubic_out(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_cubic_in_out`

```sph
fn sp_ease_cubic_in_out(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_sine_in`

```sph
fn sp_ease_sine_in(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_sine_out`

```sph
fn sp_ease_sine_out(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_sine_in_out`

```sph
fn sp_ease_sine_in_out(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_back_in`

```sph
fn sp_ease_back_in(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_back_out`

```sph
fn sp_ease_back_out(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease_bounce_out`

```sph
fn sp_ease_bounce_out(t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_ease`

```sph
fn sp_ease(kind: SpEaseKind, t: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `kind` | `SpEaseKind` | - |
| `t` | `f32` | - |

**Returns:** `f32`

### `sp_camera_create`

```sph
fn sp_camera_create(vp_x: i32, vp_y: i32, vp_w: i32, vp_h: i32): SpCamera2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `vp_x` | `i32` | - |
| `vp_y` | `i32` | - |
| `vp_w` | `i32` | - |
| `vp_h` | `i32` | - |

**Returns:** `SpCamera2D`

### `sp_camera_copy_ptr`

```sph
fn sp_camera_copy_ptr(&dst: SpCamera2D, src: *SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `dst` | `SpCamera2D` | - |
| `src` | `*SpCamera2D` | - |

### `sp_camera_set_viewport`

```sph
fn sp_camera_set_viewport(&cam: SpCamera2D, vp_x: i32, vp_y: i32, vp_w: i32, vp_h: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `vp_x` | `i32` | - |
| `vp_y` | `i32` | - |
| `vp_w` | `i32` | - |
| `vp_h` | `i32` | - |

### `sp_camera_set_position`

```sph
fn sp_camera_set_position(&cam: SpCamera2D, cx: f32, cy: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `cx` | `f32` | - |
| `cy` | `f32` | - |

### `sp_camera_set_top_left`

```sph
fn sp_camera_set_top_left(&cam: SpCamera2D, left_x: f32, top_y: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `left_x` | `f32` | - |
| `top_y` | `f32` | - |

### `sp_camera_set_zoom`

```sph
fn sp_camera_set_zoom(&cam: SpCamera2D, zoom: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `zoom` | `f32` | - |

### `sp_camera_set_bounds`

```sph
fn sp_camera_set_bounds(&cam: SpCamera2D, min_x: f32, min_y: f32, max_x: f32, max_y: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `min_x` | `f32` | - |
| `min_y` | `f32` | - |
| `max_x` | `f32` | - |
| `max_y` | `f32` | - |

### `sp_camera_clear_bounds`

```sph
fn sp_camera_clear_bounds(&cam: SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |

### `sp_camera_clamp_bounds`

```sph
fn sp_camera_clamp_bounds(&cam: SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |

### `sp_camera_follow`

```sph
fn sp_camera_follow(&cam: SpCamera2D, target_x: f32, target_y: f32, damping: f32, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `target_x` | `f32` | - |
| `target_y` | `f32` | - |
| `damping` | `f32` | - |
| `dt` | `f32` | - |

### `sp_camera_add_trauma`

```sph
fn sp_camera_add_trauma(&cam: SpCamera2D, amount: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `amount` | `f32` | - |

### `sp_camera_next_seed`

```sph
fn sp_camera_next_seed(seed: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `seed` | `i32` | - |

**Returns:** `i32`

### `sp_camera_seed_to_signed`

```sph
fn sp_camera_seed_to_signed(seed: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `seed` | `i32` | - |

**Returns:** `f32`

### `sp_camera_update`

```sph
fn sp_camera_update(&cam: SpCamera2D, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `dt` | `f32` | - |

### `sp_camera_effective_x`

```sph
fn sp_camera_effective_x(cam: SpCamera2D): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |

**Returns:** `f32`

### `sp_camera_effective_y`

```sph
fn sp_camera_effective_y(cam: SpCamera2D): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |

**Returns:** `f32`

### `sp_camera_effective_rot`

```sph
fn sp_camera_effective_rot(cam: SpCamera2D): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |

**Returns:** `f32`

### `sp_camera_world_to_screen`

```sph
fn sp_camera_world_to_screen(cam: SpCamera2D, wx: f32, wy: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `wx` | `f32` | - |
| `wy` | `f32` | - |

**Returns:** `SpVec2`

### `sp_camera_screen_to_world`

```sph
fn sp_camera_screen_to_world(cam: SpCamera2D, sx: f32, sy: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |
| `sx` | `f32` | - |
| `sy` | `f32` | - |

**Returns:** `SpVec2`

### `sp_camera_view_bounds`

```sph
fn sp_camera_view_bounds(cam: SpCamera2D): SpBounds
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `SpCamera2D` | - |

**Returns:** `SpBounds`

### `sp_gl_ext_null`

```sph
fn sp_gl_ext_null(): SpGlExt
```

**Returns:** `SpGlExt`

### `sp_gl_ext_alloc_stub`

```sph
fn sp_gl_ext_alloc_stub(&out_mem: *void, &out_vt: *void): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `out_mem` | `*void` | - |
| `out_vt` | `*void` | - |

**Returns:** `bool`

### `sp_gl_ext_call`

```sph
fn sp_gl_ext_call(ext: SpGlExt, fn_ptr: *void, a0: i64, a1: i64, a2: i64, a3: i64): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ext` | `SpGlExt` | - |
| `fn_ptr` | `*void` | - |
| `a0` | `i64` | - |
| `a1` | `i64` | - |
| `a2` | `i64` | - |
| `a3` | `i64` | - |

**Returns:** `i64`

### `sp_gl_ext_probe`

```sph
fn sp_gl_ext_probe(): SpGlExt
```

**Returns:** `SpGlExt`

### `sp_gl_ext_destroy`

```sph
fn sp_gl_ext_destroy(&ext: SpGlExt)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ext` | `SpGlExt` | - |

### `sp_shader_str_eq`

```sph
fn sp_shader_str_eq(a: string, b: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `string` | - |
| `b` | `string` | - |

**Returns:** `bool`

### `sp_shader_mgr_create`

```sph
fn sp_shader_mgr_create(capacity: i32, probe_gl: bool): SpShaderManager
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |
| `probe_gl` | `bool` | - |

**Returns:** `SpShaderManager`

### `sp_shader_mgr_destroy`

```sph
fn sp_shader_mgr_destroy(&mgr: SpShaderManager)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpShaderManager` | - |

### `sp_shader_validate_source`

```sph
fn sp_shader_validate_source(src: string, &out_err: SpError): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `src` | `string` | - |
| `out_err` | `SpError` | - |

**Returns:** `bool`

### `sp_shader_find_by_name`

```sph
fn sp_shader_find_by_name(mgr: SpShaderManager, name: string): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpShaderManager` | - |
| `name` | `string` | - |

**Returns:** `i32`

### `sp_shader_compile_stage`

```sph
fn sp_shader_compile_stage(ext: SpGlExt, stage_enum: i32, src: string, &log_buf: SpFmtBuf): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ext` | `SpGlExt` | - |
| `stage_enum` | `i32` | - |
| `src` | `string` | - |
| `log_buf` | `SpFmtBuf` | - |

**Returns:** `i32`

### `sp_shader_compile`

```sph
fn sp_shader_compile(&mgr: SpShaderManager, name: string, vert_src: string, frag_src: string, &out_err: SpError): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpShaderManager` | - |
| `name` | `string` | - |
| `vert_src` | `string` | - |
| `frag_src` | `string` | - |
| `out_err` | `SpError` | - |

**Returns:** `i32`

### `sp_shader_use`

```sph
fn sp_shader_use(mgr: SpShaderManager, shader_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpShaderManager` | - |
| `shader_id` | `i32` | - |

**Returns:** `bool`

### `sp_blend_alpha`

```sph
fn sp_blend_alpha(): i32
```

**Returns:** `i32`

### `sp_blend_additive`

```sph
fn sp_blend_additive(): i32
```

**Returns:** `i32`

### `sp_blend_opaque`

```sph
fn sp_blend_opaque(): i32
```

**Returns:** `i32`

### `sp_backend_kind_none`

```sph
fn sp_backend_kind_none(): i32
```

**Returns:** `i32`

### `sp_backend_kind_software`

```sph
fn sp_backend_kind_software(): i32
```

**Returns:** `i32`

### `sp_backend_kind_opengl`

```sph
fn sp_backend_kind_opengl(): i32
```

**Returns:** `i32`

### `sp_render_stats_zero`

```sph
fn sp_render_stats_zero(backend_kind: i32): SpRenderStats
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `backend_kind` | `i32` | - |

**Returns:** `SpRenderStats`

### `sp_quad_cmd`

```sph
fn sp_quad_cmd(x: f32, y: f32, w: f32, h: f32, color: i32, filled: bool): SpRenderQuadCmd
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |
| `color` | `i32` | - |
| `filled` | `bool` | - |

**Returns:** `SpRenderQuadCmd`

### `sp_tex_quad_cmd`

```sph
fn sp_tex_quad_cmd(tex_id: i32, sx: i32, sy: i32, sw: i32, sh: i32, dx: f32, dy: f32, dw: f32, dh: f32): SpRenderTexQuadCmd
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex_id` | `i32` | - |
| `sx` | `i32` | - |
| `sy` | `i32` | - |
| `sw` | `i32` | - |
| `sh` | `i32` | - |
| `dx` | `f32` | - |
| `dy` | `f32` | - |
| `dw` | `f32` | - |
| `dh` | `f32` | - |

**Returns:** `SpRenderTexQuadCmd`

### `sp_sprite_make`

```sph
fn sp_sprite_make(tex_id: i32, sx: i32, sy: i32, sw: i32, sh: i32, x: f32, y: f32, w: f32, h: f32): SpSprite
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex_id` | `i32` | - |
| `sx` | `i32` | - |
| `sy` | `i32` | - |
| `sw` | `i32` | - |
| `sh` | `i32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |

**Returns:** `SpSprite`

### `sp_batch_create`

```sph
fn sp_batch_create(capacity: i32): SpSpriteBatch
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |

**Returns:** `SpSpriteBatch`

### `sp_batch_destroy`

```sph
fn sp_batch_destroy(&b: SpSpriteBatch)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpSpriteBatch` | - |

### `sp_batch_begin`

```sph
fn sp_batch_begin(&b: SpSpriteBatch)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpSpriteBatch` | - |

### `sp_batch_submit`

```sph
fn sp_batch_submit(&b: SpSpriteBatch, spr: SpSprite): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpSpriteBatch` | - |
| `spr` | `SpSprite` | - |

**Returns:** `bool`

### `sp_sprite_world_bounds`

```sph
fn sp_sprite_world_bounds(spr: SpSprite): SpBounds
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `spr` | `SpSprite` | - |

**Returns:** `SpBounds`

### `sp_batch_submit_culled`

```sph
fn sp_batch_submit_culled(&b: SpSpriteBatch, spr: SpSprite, cam: SpCamera2D): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpSpriteBatch` | - |
| `spr` | `SpSprite` | - |
| `cam` | `SpCamera2D` | - |

**Returns:** `bool`

### `sp_batch_cmp`

```sph
fn sp_batch_cmp(cmds: *SpSprite, ia: i32, ib: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmds` | `*SpSprite` | - |
| `ia` | `i32` | - |
| `ib` | `i32` | - |

**Returns:** `i32`

### `sp_batch_qsort`

```sph
fn sp_batch_qsort(cmds: *SpSprite, indices: *i32, lo: i32, hi: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmds` | `*SpSprite` | - |
| `indices` | `*i32` | - |
| `lo` | `i32` | - |
| `hi` | `i32` | - |

### `sp_batch_sort`

```sph
fn sp_batch_sort(&b: SpSpriteBatch)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpSpriteBatch` | - |

### `sp_batch_flush`

```sph
fn sp_batch_flush(&b: SpSpriteBatch, backend: SpRenderBackend)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `SpSpriteBatch` | - |
| `backend` | `SpRenderBackend` | - |

### `sp_canvas_state_create`

```sph
fn sp_canvas_state_create(canvas: *SpCanvas, tex_mgr: *SpTextureManager, w: i32, h: i32): *SpCanvasBackendState
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*SpCanvas` | - |
| `tex_mgr` | `*SpTextureManager` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |

**Returns:** `*SpCanvasBackendState`

### `sp_canvas_state_destroy`

```sph
fn sp_canvas_state_destroy(st: *SpCanvasBackendState)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |

### `sp_canvas_state_flush`

```sph
fn sp_canvas_state_flush(st: *SpCanvasBackendState)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |

### `sp_canvas_state_begin_frame`

```sph
fn sp_canvas_state_begin_frame(st: *SpCanvasBackendState, clear_color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `clear_color` | `i32` | - |

### `sp_canvas_state_end_frame`

```sph
fn sp_canvas_state_end_frame(st: *SpCanvasBackendState)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |

### `sp_canvas_state_set_viewport`

```sph
fn sp_canvas_state_set_viewport(st: *SpCanvasBackendState, rect: *SpRecti)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `rect` | `*SpRecti` | - |

### `sp_canvas_state_set_camera`

```sph
fn sp_canvas_state_set_camera(st: *SpCanvasBackendState, cam: *SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `cam` | `*SpCamera2D` | - |

### `sp_canvas_state_read_cam`

```sph
fn sp_canvas_state_read_cam(st: *SpCanvasBackendState): SpCamera2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |

**Returns:** `SpCamera2D`

### `sp_canvas_state_draw_quad`

```sph
fn sp_canvas_state_draw_quad(st: *SpCanvasBackendState, cmd: *SpRenderQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `cmd` | `*SpRenderQuadCmd` | - |

### `sp_canvas_state_draw_tex_quad`

```sph
fn sp_canvas_state_draw_tex_quad(st: *SpCanvasBackendState, cmd: *SpRenderTexQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `cmd` | `*SpRenderTexQuadCmd` | - |

### `sp_canvas_state_draw_line`

```sph
fn sp_canvas_state_draw_line(st: *SpCanvasBackendState, cmd: *SpRenderLineCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `cmd` | `*SpRenderLineCmd` | - |

### `sp_canvas_state_draw_circle`

```sph
fn sp_canvas_state_draw_circle(st: *SpCanvasBackendState, cmd: *SpRenderCircleCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `cmd` | `*SpRenderCircleCmd` | - |

### `sp_canvas_state_draw_text`

```sph
fn sp_canvas_state_draw_text(st: *SpCanvasBackendState, cmd: *SpRenderTextCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `cmd` | `*SpRenderTextCmd` | - |

### `sp_canvas_state_get_stats`

```sph
fn sp_canvas_state_get_stats(st: *SpCanvasBackendState, out_stats: *SpRenderStats)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpCanvasBackendState` | - |
| `out_stats` | `*SpRenderStats` | - |

### `sp_gl_state_create`

```sph
fn sp_gl_state_create(gl: *SpGLContext, tex_mgr: *SpTextureManager, w: i32, h: i32): *SpGLBackendState
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `gl` | `*SpGLContext` | - |
| `tex_mgr` | `*SpTextureManager` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |

**Returns:** `*SpGLBackendState`

### `sp_gl_state_destroy`

```sph
fn sp_gl_state_destroy(st: *SpGLBackendState)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |

### `sp_gl_state_is_active`

```sph
fn sp_gl_state_is_active(st: *SpGLBackendState): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |

**Returns:** `bool`

### `sp_gl_state_read_cam`

```sph
fn sp_gl_state_read_cam(st: *SpGLBackendState): SpCamera2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |

**Returns:** `SpCamera2D`

### `sp_gl_state_apply_blend`

```sph
fn sp_gl_state_apply_blend(st: *SpGLBackendState, blend_mode: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `blend_mode` | `i32` | - |

### `sp_gl_state_begin_frame`

```sph
fn sp_gl_state_begin_frame(st: *SpGLBackendState, clear_color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `clear_color` | `i32` | - |

### `sp_gl_state_flush`

```sph
fn sp_gl_state_flush(st: *SpGLBackendState)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |

### `sp_gl_state_end_frame`

```sph
fn sp_gl_state_end_frame(st: *SpGLBackendState)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |

### `sp_gl_state_set_viewport`

```sph
fn sp_gl_state_set_viewport(st: *SpGLBackendState, rect: *SpRecti)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `rect` | `*SpRecti` | - |

### `sp_gl_state_set_camera`

```sph
fn sp_gl_state_set_camera(st: *SpGLBackendState, cam: *SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `cam` | `*SpCamera2D` | - |

### `sp_gl_state_push_quad`

```sph
fn sp_gl_state_push_quad(st: *SpGLBackendState, x0: f32, y0: f32, x1: f32, y1: f32, x2: f32, y2: f32, x3: f32, y3: f32, u0: f32, v0: f32, u1: f32, v1: f32, abgr: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `x0` | `f32` | - |
| `y0` | `f32` | - |
| `x1` | `f32` | - |
| `y1` | `f32` | - |
| `x2` | `f32` | - |
| `y2` | `f32` | - |
| `x3` | `f32` | - |
| `y3` | `f32` | - |
| `u0` | `f32` | - |
| `v0` | `f32` | - |
| `u1` | `f32` | - |
| `v1` | `f32` | - |
| `abgr` | `i32` | - |

### `sp_gl_state_draw_line`

```sph
fn sp_gl_state_draw_line(st: *SpGLBackendState, cmd: *SpRenderLineCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `cmd` | `*SpRenderLineCmd` | - |

### `sp_gl_state_draw_quad`

```sph
fn sp_gl_state_draw_quad(st: *SpGLBackendState, cmd: *SpRenderQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `cmd` | `*SpRenderQuadCmd` | - |

### `sp_gl_state_draw_tex_quad`

```sph
fn sp_gl_state_draw_tex_quad(st: *SpGLBackendState, cmd: *SpRenderTexQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `cmd` | `*SpRenderTexQuadCmd` | - |

### `sp_gl_state_draw_circle`

```sph
fn sp_gl_state_draw_circle(st: *SpGLBackendState, cmd: *SpRenderCircleCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `cmd` | `*SpRenderCircleCmd` | - |

### `sp_gl_state_ensure_font`

```sph
fn sp_gl_state_ensure_font(st: *SpGLBackendState)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |

### `sp_gl_state_draw_text`

```sph
fn sp_gl_state_draw_text(st: *SpGLBackendState, cmd: *SpRenderTextCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `cmd` | `*SpRenderTextCmd` | - |

### `sp_gl_state_get_stats`

```sph
fn sp_gl_state_get_stats(st: *SpGLBackendState, out_stats: *SpRenderStats)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `st` | `*SpGLBackendState` | - |
| `out_stats` | `*SpRenderStats` | - |

### `sp_tile_grid_create`

```sph
fn sp_tile_grid_create(cols: i32, rows: i32, tile_size: i32): SpTileGrid
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cols` | `i32` | - |
| `rows` | `i32` | - |
| `tile_size` | `i32` | - |

**Returns:** `SpTileGrid`

### `sp_tile_grid_destroy`

```sph
fn sp_tile_grid_destroy(&grid: SpTileGrid)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |

### `sp_tile_grid_in_bounds`

```sph
fn sp_tile_grid_in_bounds(grid: SpTileGrid, col: i32, row: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |

**Returns:** `bool`

### `sp_tile_grid_set`

```sph
fn sp_tile_grid_set(grid: SpTileGrid, col: i32, row: i32, tile_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |
| `tile_id` | `i32` | - |

### `sp_tile_grid_get`

```sph
fn sp_tile_grid_get(grid: SpTileGrid, col: i32, row: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |

**Returns:** `i32`

### `sp_tile_grid_clear`

```sph
fn sp_tile_grid_clear(grid: SpTileGrid, tile_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |
| `tile_id` | `i32` | - |

### `sp_tile_grid_auto_mask_4bit`

```sph
fn sp_tile_grid_auto_mask_4bit(grid: SpTileGrid, col: i32, row: i32, solid_min: i32, solid_max: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |
| `solid_min` | `i32` | - |
| `solid_max` | `i32` | - |

**Returns:** `i32`

### `sp_tile_grid_save_ascii`

```sph
fn sp_tile_grid_save_ascii(grid: SpTileGrid, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_tile_grid_step_ascii`

```sph
fn sp_tile_grid_step_ascii(grid: SpTileGrid, ch: i32, &col: i32, &row: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |
| `ch` | `i32` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |

### `sp_tile_grid_load_ascii`

```sph
fn sp_tile_grid_load_ascii(grid: SpTileGrid, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpTileGrid` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_lightmap_create`

```sph
fn sp_lightmap_create(width: i32, height: i32): SpLightmap
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `width` | `i32` | - |
| `height` | `i32` | - |

**Returns:** `SpLightmap`

### `sp_lightmap_destroy`

```sph
fn sp_lightmap_destroy(&lm: SpLightmap)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lm` | `SpLightmap` | - |

### `sp_lightmap_clear`

```sph
fn sp_lightmap_clear(lm: SpLightmap, amb_r: f32, amb_g: f32, amb_b: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lm` | `SpLightmap` | - |
| `amb_r` | `f32` | - |
| `amb_g` | `f32` | - |
| `amb_b` | `f32` | - |

### `sp_light_clamp_min0`

```sph
fn sp_light_clamp_min0(v: f32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `v` | `f32` | - |

**Returns:** `i32`

### `sp_lightmap_accumulate_simd`

```sph
fn sp_lightmap_accumulate_simd(lm: SpLightmap, light: SpLight2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lm` | `SpLightmap` | - |
| `light` | `SpLight2D` | - |

### `sp_lightmap_apply_to_canvas`

```sph
fn sp_lightmap_apply_to_canvas(lm: SpLightmap, ce: SpCanvas)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lm` | `SpLightmap` | - |
| `ce` | `SpCanvas` | - |

### `sp_light_point`

```sph
fn sp_light_point(): i32
```

**Returns:** `i32`

### `sp_light_radial`

```sph
fn sp_light_radial(): i32
```

**Returns:** `i32`

### `sp_light_directional`

```sph
fn sp_light_directional(): i32
```

**Returns:** `i32`

### `sp_atten_linear`

```sph
fn sp_atten_linear(): i32
```

**Returns:** `i32`

### `sp_atten_quadratic`

```sph
fn sp_atten_quadratic(): i32
```

**Returns:** `i32`

### `sp_atten_smooth`

```sph
fn sp_atten_smooth(): i32
```

**Returns:** `i32`

### `sp_light_ex_point`

```sph
fn sp_light_ex_point(x: f32, y: f32, radius: f32, intensity: f32): SpLight2DEx
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `radius` | `f32` | - |
| `intensity` | `f32` | - |

**Returns:** `SpLight2DEx`

### `sp_lightmap_accumulate_scalar`

```sph
fn sp_lightmap_accumulate_scalar(lm: SpLightmap, light: SpLight2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lm` | `SpLightmap` | - |
| `light` | `SpLight2D` | - |

### `sp_light_eval_attenuation`

```sph
fn sp_light_eval_attenuation(light: SpLight2DEx, d2: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `light` | `SpLight2DEx` | - |
| `d2` | `f32` | - |

**Returns:** `f32`

### `sp_lightmap_accumulate_ex`

```sph
fn sp_lightmap_accumulate_ex(lm: SpLightmap, light: SpLight2DEx, layer_mask: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lm` | `SpLightmap` | - |
| `light` | `SpLight2DEx` | - |
| `layer_mask` | `i32` | - |

### `sp_light_ray_visible`

```sph
fn sp_light_ray_visible(occ: *SpOcclusionGrid, ray: *SpLightRay): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `occ` | `*SpOcclusionGrid` | - |
| `ray` | `*SpLightRay` | - |

**Returns:** `bool`

### `sp_lightmap_accumulate_occluded`

```sph
fn sp_lightmap_accumulate_occluded(lm: *SpLightmap, light: *SpLight2DEx, occ: *SpOcclusionGrid)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lm` | `*SpLightmap` | - |
| `light` | `*SpLight2DEx` | - |
| `occ` | `*SpOcclusionGrid` | - |

### `sp_lightmap_accumulate_normal_simd`

```sph
fn sp_lightmap_accumulate_normal_simd(lm: *SpLightmap, light: *SpLight2D, surf: *SpNormalSurface)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `lm` | `*SpLightmap` | - |
| `light` | `*SpLight2D` | - |
| `surf` | `*SpNormalSurface` | - |

### `sp_fx_vignette`

```sph
fn sp_fx_vignette(ce: SpCanvas, strength: f32, softness: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `strength` | `f32` | - |
| `softness` | `f32` | - |

### `sp_fx_color_grade`

```sph
fn sp_fx_color_grade(ce: SpCanvas, mul_r: f32, mul_g: f32, mul_b: f32, brightness: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `mul_r` | `f32` | - |
| `mul_g` | `f32` | - |
| `mul_b` | `f32` | - |
| `brightness` | `f32` | - |

### `sp_fx_bloom`

```sph
fn sp_fx_bloom(ce: SpCanvas, threshold: i32, intensity: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ce` | `SpCanvas` | - |
| `threshold` | `i32` | - |
| `intensity` | `f32` | - |

### `sp_aabb_create`

```sph
fn sp_aabb_create(x: f32, y: f32, w: f32, h: f32): SpAABB
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |

**Returns:** `SpAABB`

### `sp_aabb_intersects`

```sph
fn sp_aabb_intersects(a: SpAABB, b: SpAABB): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpAABB` | - |
| `b` | `SpAABB` | - |

**Returns:** `bool`

### `sp_point_in_aabb`

```sph
fn sp_point_in_aabb(px: f32, py: f32, box: SpAABB): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `px` | `f32` | - |
| `py` | `f32` | - |
| `box` | `SpAABB` | - |

**Returns:** `bool`

### `sp_simd_check_4_boxes_in_bounds`

```sph
fn sp_simd_check_4_boxes_in_bounds(b1: SpAABB, b2: SpAABB, b3: SpAABB, b4: SpAABB, bounds_min: f32, bounds_max: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b1` | `SpAABB` | - |
| `b2` | `SpAABB` | - |
| `b3` | `SpAABB` | - |
| `b4` | `SpAABB` | - |
| `bounds_min` | `f32` | - |
| `bounds_max` | `f32` | - |

**Returns:** `bool`

### `sp_spatial_grid_create`

```sph
fn sp_spatial_grid_create(world_w: i32, world_h: i32, cell_size: i32, max_per_cell: i32): SpSpatialGrid
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `world_w` | `i32` | - |
| `world_h` | `i32` | - |
| `cell_size` | `i32` | - |
| `max_per_cell` | `i32` | - |

**Returns:** `SpSpatialGrid`

### `sp_spatial_grid_destroy`

```sph
fn sp_spatial_grid_destroy(&grid: SpSpatialGrid)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpSpatialGrid` | - |

### `sp_spatial_grid_clear`

```sph
fn sp_spatial_grid_clear(grid: SpSpatialGrid)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpSpatialGrid` | - |

### `sp_spatial_grid_insert`

```sph
fn sp_spatial_grid_insert(grid: SpSpatialGrid, entity_id: i32, box: SpAABB)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `grid` | `SpSpatialGrid` | - |
| `entity_id` | `i32` | - |
| `box` | `SpAABB` | - |

### `sp_physics_body_create`

```sph
fn sp_physics_body_create(x: f32, y: f32, w: f32, h: f32): SpPhysicsBody
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |

**Returns:** `SpPhysicsBody`

### `sp_physics_body_step`

```sph
fn sp_physics_body_step(&body: SpPhysicsBody, gravity_x: f32, gravity_y: f32, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `body` | `SpPhysicsBody` | - |
| `gravity_x` | `f32` | - |
| `gravity_y` | `f32` | - |
| `dt` | `f32` | - |

### `sp_col_shape_aabb`

```sph
fn sp_col_shape_aabb(): i32
```

**Returns:** `i32`

### `sp_col_shape_circle`

```sph
fn sp_col_shape_circle(): i32
```

**Returns:** `i32`

### `sp_col_shape_obb`

```sph
fn sp_col_shape_obb(): i32
```

**Returns:** `i32`

### `sp_col_shape_capsule`

```sph
fn sp_col_shape_capsule(): i32
```

**Returns:** `i32`

### `sp_col_shape_polygon`

```sph
fn sp_col_shape_polygon(): i32
```

**Returns:** `i32`

### `sp_shape_empty`

```sph
fn sp_shape_empty(): SpShape2D
```

**Returns:** `SpShape2D`

### `sp_shape_make_aabb`

```sph
fn sp_shape_make_aabb(half_w: f32, half_h: f32): SpShape2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `half_w` | `f32` | - |
| `half_h` | `f32` | - |

**Returns:** `SpShape2D`

### `sp_shape_make_circle`

```sph
fn sp_shape_make_circle(radius: f32): SpShape2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `radius` | `f32` | - |

**Returns:** `SpShape2D`

### `sp_shape_make_obb`

```sph
fn sp_shape_make_obb(half_w: f32, half_h: f32): SpShape2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `half_w` | `f32` | - |
| `half_h` | `f32` | - |

**Returns:** `SpShape2D`

### `sp_shape_make_capsule`

```sph
fn sp_shape_make_capsule(radius: f32, half_len: f32): SpShape2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `radius` | `f32` | - |
| `half_len` | `f32` | - |

**Returns:** `SpShape2D`

### `sp_shape_make_polygon`

```sph
fn sp_shape_make_polygon(): SpShape2D
```

**Returns:** `SpShape2D`

### `sp_shape_poly_add_vertex`

```sph
fn sp_shape_poly_add_vertex(&s: SpShape2D, x: f32, y: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `SpShape2D` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |

**Returns:** `bool`

### `sp_shape_poly_get_x`

```sph
fn sp_shape_poly_get_x(s: *SpShape2D, idx: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*SpShape2D` | - |
| `idx` | `i32` | - |

**Returns:** `f32`

### `sp_shape_poly_get_y`

```sph
fn sp_shape_poly_get_y(s: *SpShape2D, idx: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*SpShape2D` | - |
| `idx` | `i32` | - |

**Returns:** `f32`

### `sp_shape_world_center`

```sph
fn sp_shape_world_center(s: *SpShape2D, pos_x: f32, pos_y: f32, rot: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*SpShape2D` | - |
| `pos_x` | `f32` | - |
| `pos_y` | `f32` | - |
| `rot` | `f32` | - |

**Returns:** `SpVec2`

### `sp_shape_compute_inertia`

```sph
fn sp_shape_compute_inertia(s: *SpShape2D, mass: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*SpShape2D` | - |
| `mass` | `f32` | - |

**Returns:** `f32`

### `sp_shape_compute_aabb`

```sph
fn sp_shape_compute_aabb(s: *SpShape2D, pose: *SpPose2D): SpAABB
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*SpShape2D` | - |
| `pose` | `*SpPose2D` | - |

**Returns:** `SpAABB`

### `sp_spatial_hash_create`

```sph
fn sp_spatial_hash_create(cell_size: f32, bucket_pow2: i32, max_nodes: i32, body_cap: i32): SpSpatialHash
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cell_size` | `f32` | - |
| `bucket_pow2` | `i32` | - |
| `max_nodes` | `i32` | - |
| `body_cap` | `i32` | - |

**Returns:** `SpSpatialHash`

### `sp_spatial_hash_destroy_ptr`

```sph
fn sp_spatial_hash_destroy_ptr(sh: *SpSpatialHash)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sh` | `*SpSpatialHash` | - |

### `sp_spatial_hash_destroy`

```sph
fn sp_spatial_hash_destroy(&sh: SpSpatialHash)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sh` | `SpSpatialHash` | - |

### `sp_spatial_hash_clear_ptr`

```sph
fn sp_spatial_hash_clear_ptr(sh: *SpSpatialHash)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sh` | `*SpSpatialHash` | - |

### `sp_spatial_hash_clear`

```sph
fn sp_spatial_hash_clear(&sh: SpSpatialHash)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sh` | `SpSpatialHash` | - |

### `sp_spatial_cell_coord`

```sph
fn sp_spatial_cell_coord(val: f32, inv_cs: f32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `val` | `f32` | - |
| `inv_cs` | `f32` | - |

**Returns:** `i32`

### `sp_spatial_hash_cell`

```sph
fn sp_spatial_hash_cell(cx: i32, cy: i32, mask: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cx` | `i32` | - |
| `cy` | `i32` | - |
| `mask` | `i32` | - |

**Returns:** `i32`

### `sp_spatial_hash_insert`

```sph
fn sp_spatial_hash_insert(sh: *SpSpatialHash, body_idx: i32, box: *SpAABB)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sh` | `*SpSpatialHash` | - |
| `body_idx` | `i32` | - |
| `box` | `*SpAABB` | - |

### `sp_spatial_hash_query`

```sph
fn sp_spatial_hash_query(sh: *SpSpatialHash, box: *SpAABB, out: *SpHashQueryOut): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sh` | `*SpSpatialHash` | - |
| `box` | `*SpAABB` | - |
| `out` | `*SpHashQueryOut` | - |

**Returns:** `i32`

### `sp_simd_aabb_overlap_4`

```sph
fn sp_simd_aabb_overlap_4(ref_box: *SpAABB, b0: *SpAABB, b1: *SpAABB, b2: *SpAABB, b3: *SpAABB): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ref_box` | `*SpAABB` | - |
| `b0` | `*SpAABB` | - |
| `b1` | `*SpAABB` | - |
| `b2` | `*SpAABB` | - |
| `b3` | `*SpAABB` | - |

**Returns:** `i32`

### `sp_manifold_empty`

```sph
fn sp_manifold_empty(): SpContactManifold
```

**Returns:** `SpContactManifold`

### `sp_wpoly_set`

```sph
fn sp_wpoly_set(wp: *SpWorldPoly, idx: i32, x: f32, y: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `wp` | `*SpWorldPoly` | - |
| `idx` | `i32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |

### `sp_wpoly_get_x`

```sph
fn sp_wpoly_get_x(wp: *SpWorldPoly, idx: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `wp` | `*SpWorldPoly` | - |
| `idx` | `i32` | - |

**Returns:** `f32`

### `sp_wpoly_get_y`

```sph
fn sp_wpoly_get_y(wp: *SpWorldPoly, idx: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `wp` | `*SpWorldPoly` | - |
| `idx` | `i32` | - |

**Returns:** `f32`

### `sp_extract_world_poly`

```sph
fn sp_extract_world_poly(p: *SpBodyShapePair, wp: *SpWorldPoly): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpBodyShapePair` | - |
| `wp` | `*SpWorldPoly` | - |

**Returns:** `bool`

### `sp_poly_project`

```sph
fn sp_poly_project(wp: *SpWorldPoly, axis: SpVec2, out_min_max: *SpVec2)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `wp` | `*SpWorldPoly` | - |
| `axis` | `SpVec2` | - |
| `out_min_max` | `*SpVec2` | - |

### `sp_sat_test_axes`

```sph
fn sp_sat_test_axes(poly_axes: *SpWorldPoly, pa: *SpWorldPoly, pb: *SpWorldPoly, best_pen: *f32, best_nx: *f32, best_ny: *f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `poly_axes` | `*SpWorldPoly` | - |
| `pa` | `*SpWorldPoly` | - |
| `pb` | `*SpWorldPoly` | - |
| `best_pen` | `*f32` | - |
| `best_nx` | `*f32` | - |
| `best_ny` | `*f32` | - |

**Returns:** `bool`

### `sp_collide_polys_sat`

```sph
fn sp_collide_polys_sat(pa: *SpWorldPoly, pb: *SpWorldPoly, out_m: *SpContactManifold): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pa` | `*SpWorldPoly` | - |
| `pb` | `*SpWorldPoly` | - |
| `out_m` | `*SpContactManifold` | - |

**Returns:** `bool`

### `sp_collide_aabb_aabb`

```sph
fn sp_collide_aabb_aabb(pa: *SpBodyShapePair, pb: *SpBodyShapePair, out_m: *SpContactManifold): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pa` | `*SpBodyShapePair` | - |
| `pb` | `*SpBodyShapePair` | - |
| `out_m` | `*SpContactManifold` | - |

**Returns:** `bool`

### `sp_collide_circle_circle`

```sph
fn sp_collide_circle_circle(pa: *SpBodyShapePair, pb: *SpBodyShapePair, out_m: *SpContactManifold): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pa` | `*SpBodyShapePair` | - |
| `pb` | `*SpBodyShapePair` | - |
| `out_m` | `*SpContactManifold` | - |

**Returns:** `bool`

### `sp_collide_circle_poly`

```sph
fn sp_collide_circle_poly(circ: *SpBodyShapePair, poly_pair: *SpBodyShapePair, out_m: *SpContactManifold): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `circ` | `*SpBodyShapePair` | - |
| `poly_pair` | `*SpBodyShapePair` | - |
| `out_m` | `*SpContactManifold` | - |

**Returns:** `bool`

### `sp_capsule_endpoints`

```sph
fn sp_capsule_endpoints(p: *SpBodyShapePair, out_a: *SpVec2, out_b: *SpVec2)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `*SpBodyShapePair` | - |
| `out_a` | `*SpVec2` | - |
| `out_b` | `*SpVec2` | - |

### `sp_collide_capsule_other`

```sph
fn sp_collide_capsule_other(cap: *SpBodyShapePair, other: *SpBodyShapePair, out_m: *SpContactManifold): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cap` | `*SpBodyShapePair` | - |
| `other` | `*SpBodyShapePair` | - |
| `out_m` | `*SpContactManifold` | - |

**Returns:** `bool`

### `sp_collide_pairs`

```sph
fn sp_collide_pairs(pa: *SpBodyShapePair, pb: *SpBodyShapePair, out_m: *SpContactManifold): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pa` | `*SpBodyShapePair` | - |
| `pb` | `*SpBodyShapePair` | - |
| `out_m` | `*SpContactManifold` | - |

**Returns:** `bool`

### `sp_entity_null`

```sph
fn sp_entity_null(): SpEntityId
```

**Returns:** `SpEntityId`

### `sp_entity_is_null`

```sph
fn sp_entity_is_null(id: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `id` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_entity_eq`

```sph
fn sp_entity_eq(a: SpEntityId, b: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpEntityId` | - |
| `b` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_obj_name_stride`

```sph
fn sp_obj_name_stride(): i32
```

**Returns:** `i32`

### `sp_obj_write_name`

```sph
fn sp_obj_write_name(names_ptr: *u8, slot: i32, label: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `names_ptr` | `*u8` | - |
| `slot` | `i32` | - |
| `label` | `string` | - |

### `sp_obj_is_alive`

```sph
fn sp_obj_is_alive(tbl: *SpObjectTable, id: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_obj_get_name_ptr`

```sph
fn sp_obj_get_name_ptr(tbl: *SpObjectTable, id: SpEntityId): *u8
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*u8`

### `sp_object_table_create`

```sph
fn sp_object_table_create(max_entities: i32): *SpObjectTable
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `max_entities` | `i32` | - |

**Returns:** `*SpObjectTable`

### `sp_object_table_destroy`

```sph
fn sp_object_table_destroy(tbl: *SpObjectTable)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |

### `sp_obj_slot_id`

```sph
fn sp_obj_slot_id(tbl: *SpObjectTable, slot: i32): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `slot` | `i32` | - |

**Returns:** `SpEntityId`

### `sp_obj_create`

```sph
fn sp_obj_create(tbl: *SpObjectTable, name: string): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `name` | `string` | - |

**Returns:** `SpEntityId`

### `sp_obj_set_active`

```sph
fn sp_obj_set_active(tbl: *SpObjectTable, id: SpEntityId, val: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |
| `val` | `bool` | - |

### `sp_obj_is_active`

```sph
fn sp_obj_is_active(tbl: *SpObjectTable, id: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_obj_is_active_in_hierarchy`

```sph
fn sp_obj_is_active_in_hierarchy(tbl: *SpObjectTable, id: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_obj_set_visible`

```sph
fn sp_obj_set_visible(tbl: *SpObjectTable, id: SpEntityId, val: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |
| `val` | `bool` | - |

### `sp_obj_is_visible`

```sph
fn sp_obj_is_visible(tbl: *SpObjectTable, id: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_obj_set_persistent`

```sph
fn sp_obj_set_persistent(tbl: *SpObjectTable, id: SpEntityId, val: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |
| `val` | `bool` | - |

### `sp_obj_is_persistent`

```sph
fn sp_obj_is_persistent(tbl: *SpObjectTable, id: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_obj_set_tag`

```sph
fn sp_obj_set_tag(tbl: *SpObjectTable, id: SpEntityId, tag: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |
| `tag` | `i32` | - |

### `sp_obj_get_tag`

```sph
fn sp_obj_get_tag(tbl: *SpObjectTable, id: SpEntityId): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `i32`

### `sp_obj_set_layer`

```sph
fn sp_obj_set_layer(tbl: *SpObjectTable, id: SpEntityId, layer: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |
| `layer` | `i32` | - |

### `sp_obj_get_layer`

```sph
fn sp_obj_get_layer(tbl: *SpObjectTable, id: SpEntityId): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `i32`

### `sp_obj_set_name`

```sph
fn sp_obj_set_name(tbl: *SpObjectTable, id: SpEntityId, name: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |
| `name` | `string` | - |

### `sp_obj_name_eq`

```sph
fn sp_obj_name_eq(tbl: *SpObjectTable, id: SpEntityId, target: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |
| `target` | `string` | - |

**Returns:** `bool`

### `sp_obj_detach_from_parent_slot`

```sph
fn sp_obj_detach_from_parent_slot(tbl: *SpObjectTable, c: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `c` | `i32` | - |

### `sp_obj_would_cycle`

```sph
fn sp_obj_would_cycle(tbl: *SpObjectTable, child_slot: i32, parent_slot: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `child_slot` | `i32` | - |
| `parent_slot` | `i32` | - |

**Returns:** `bool`

### `sp_obj_set_parent`

```sph
fn sp_obj_set_parent(tbl: *SpObjectTable, child: SpEntityId, parent: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `child` | `SpEntityId` | - |
| `parent` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_obj_get_parent`

```sph
fn sp_obj_get_parent(tbl: *SpObjectTable, id: SpEntityId): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `SpEntityId`

### `sp_obj_get_first_child`

```sph
fn sp_obj_get_first_child(tbl: *SpObjectTable, id: SpEntityId): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `SpEntityId`

### `sp_obj_get_next_sibling`

```sph
fn sp_obj_get_next_sibling(tbl: *SpObjectTable, id: SpEntityId): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

**Returns:** `SpEntityId`

### `sp_obj_destroy_deferred`

```sph
fn sp_obj_destroy_deferred(tbl: *SpObjectTable, id: SpEntityId)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

### `sp_obj_destroy_slot_recursive`

```sph
fn sp_obj_destroy_slot_recursive(tbl: *SpObjectTable, slot: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `slot` | `i32` | - |

**Returns:** `i32`

### `sp_obj_flush_destroyed`

```sph
fn sp_obj_flush_destroyed(tbl: *SpObjectTable): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |

**Returns:** `i32`

### `sp_obj_find_by_name`

```sph
fn sp_obj_find_by_name(tbl: *SpObjectTable, name: string): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `name` | `string` | - |

**Returns:** `SpEntityId`

### `sp_obj_find_by_tag`

```sph
fn sp_obj_find_by_tag(tbl: *SpObjectTable, tag: i32, out_ids: *SpEntityId, max_out: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tbl` | `*SpObjectTable` | - |
| `tag` | `i32` | - |
| `out_ids` | `*SpEntityId` | - |
| `max_out` | `i32` | - |

**Returns:** `i32`

### `sp_ev_any`

```sph
fn sp_ev_any(): i32
```

**Returns:** `i32`

### `sp_ev_none`

```sph
fn sp_ev_none(): i32
```

**Returns:** `i32`

### `sp_ev_scene_change`

```sph
fn sp_ev_scene_change(): i32
```

**Returns:** `i32`

### `sp_ev_obj_created`

```sph
fn sp_ev_obj_created(): i32
```

**Returns:** `i32`

### `sp_ev_obj_destroyed`

```sph
fn sp_ev_obj_destroyed(): i32
```

**Returns:** `i32`

### `sp_ev_collision_enter`

```sph
fn sp_ev_collision_enter(): i32
```

**Returns:** `i32`

### `sp_ev_collision_stay`

```sph
fn sp_ev_collision_stay(): i32
```

**Returns:** `i32`

### `sp_ev_collision_exit`

```sph
fn sp_ev_collision_exit(): i32
```

**Returns:** `i32`

### `sp_ev_trigger_enter`

```sph
fn sp_ev_trigger_enter(): i32
```

**Returns:** `i32`

### `sp_ev_trigger_exit`

```sph
fn sp_ev_trigger_exit(): i32
```

**Returns:** `i32`

### `sp_ev_input_action`

```sph
fn sp_ev_input_action(): i32
```

**Returns:** `i32`

### `sp_ev_anim_event`

```sph
fn sp_ev_anim_event(): i32
```

**Returns:** `i32`

### `sp_ev_ui_click`

```sph
fn sp_ev_ui_click(): i32
```

**Returns:** `i32`

### `sp_ev_ui_change`

```sph
fn sp_ev_ui_change(): i32
```

**Returns:** `i32`

### `sp_ev_custom_base`

```sph
fn sp_ev_custom_base(): i32
```

**Returns:** `i32`

### `sp_event_make`

```sph
fn sp_event_make(type_id: i32, priority: i32, src: SpEntityId, dst: SpEntityId): SpEvent
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `type_id` | `i32` | - |
| `priority` | `i32` | - |
| `src` | `SpEntityId` | - |
| `dst` | `SpEntityId` | - |

**Returns:** `SpEvent`

### `sp_event_source`

```sph
fn sp_event_source(ev: SpEvent): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ev` | `SpEvent` | - |

**Returns:** `SpEntityId`

### `sp_event_target`

```sph
fn sp_event_target(ev: SpEvent): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ev` | `SpEvent` | - |

**Returns:** `SpEntityId`

### `sp_event_bus_create`

```sph
fn sp_event_bus_create(max_queue: i32, max_subs: i32): SpEventBus
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `max_queue` | `i32` | - |
| `max_subs` | `i32` | - |

**Returns:** `SpEventBus`

### `sp_event_bus_destroy`

```sph
fn sp_event_bus_destroy(&bus: SpEventBus)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `SpEventBus` | - |

### `sp_event_flush_unsubs_ptr`

```sph
fn sp_event_flush_unsubs_ptr(bus: *SpEventBus)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `*SpEventBus` | - |

### `sp_event_subscribe_ptr`

```sph
fn sp_event_subscribe_ptr(bus: *SpEventBus, type_id: i32, listener: SpEventListener): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `*SpEventBus` | - |
| `type_id` | `i32` | - |
| `listener` | `SpEventListener` | - |

**Returns:** `i32`

### `sp_event_subscribe`

```sph
fn sp_event_subscribe(&bus: SpEventBus, type_id: i32, listener: SpEventListener): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `SpEventBus` | - |
| `type_id` | `i32` | - |
| `listener` | `SpEventListener` | - |

**Returns:** `i32`

### `sp_event_unsubscribe_ptr`

```sph
fn sp_event_unsubscribe_ptr(bus: *SpEventBus, sub_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `*SpEventBus` | - |
| `sub_id` | `i32` | - |

### `sp_event_unsubscribe`

```sph
fn sp_event_unsubscribe(&bus: SpEventBus, sub_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `SpEventBus` | - |
| `sub_id` | `i32` | - |

### `sp_event_emit_ptr`

```sph
fn sp_event_emit_ptr(bus: *SpEventBus, ev: SpEvent): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `*SpEventBus` | - |
| `ev` | `SpEvent` | - |

**Returns:** `bool`

### `sp_event_emit`

```sph
fn sp_event_emit(&bus: SpEventBus, ev: SpEvent): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `SpEventBus` | - |
| `ev` | `SpEvent` | - |

**Returns:** `bool`

### `sp_event_post_ptr`

```sph
fn sp_event_post_ptr(bus: *SpEventBus, ev: SpEvent): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `*SpEventBus` | - |
| `ev` | `SpEvent` | - |

**Returns:** `bool`

### `sp_event_post`

```sph
fn sp_event_post(&bus: SpEventBus, ev: SpEvent): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `SpEventBus` | - |
| `ev` | `SpEvent` | - |

**Returns:** `bool`

### `sp_event_dispatch_queued_ptr`

```sph
fn sp_event_dispatch_queued_ptr(bus: *SpEventBus): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `*SpEventBus` | - |

**Returns:** `i32`

### `sp_event_dispatch_queued`

```sph
fn sp_event_dispatch_queued(&bus: SpEventBus): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bus` | `SpEventBus` | - |

**Returns:** `i32`

### `sp_rb_static`

```sph
fn sp_rb_static(): i32
```

**Returns:** `i32`

### `sp_rb_dynamic`

```sph
fn sp_rb_dynamic(): i32
```

**Returns:** `i32`

### `sp_rb_kinematic`

```sph
fn sp_rb_kinematic(): i32
```

**Returns:** `i32`

### `sp_joint_none`

```sph
fn sp_joint_none(): i32
```

**Returns:** `i32`

### `sp_joint_distance`

```sph
fn sp_joint_distance(): i32
```

**Returns:** `i32`

### `sp_joint_revolute`

```sph
fn sp_joint_revolute(): i32
```

**Returns:** `i32`

### `sp_joint_spring`

```sph
fn sp_joint_spring(): i32
```

**Returns:** `i32`

### `sp_joint_fixed`

```sph
fn sp_joint_fixed(): i32
```

**Returns:** `i32`

### `sp_body_id_null`

```sph
fn sp_body_id_null(): SpBodyId
```

**Returns:** `SpBodyId`

### `sp_joint_id_null`

```sph
fn sp_joint_id_null(): SpJointId
```

**Returns:** `SpJointId`

### `sp_rb_desc_default`

```sph
fn sp_rb_desc_default(kind: i32, x: f32, y: f32): SpRigidBodyDesc
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `kind` | `i32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |

**Returns:** `SpRigidBodyDesc`

### `sp_phys_world_create`

```sph
fn sp_phys_world_create(gx: f32, gy: f32, max_bodies: i32): SpPhysicsWorld
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `gx` | `f32` | - |
| `gy` | `f32` | - |
| `max_bodies` | `i32` | - |

**Returns:** `SpPhysicsWorld`

### `sp_phys_world_destroy`

```sph
fn sp_phys_world_destroy(&w: SpPhysicsWorld)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `SpPhysicsWorld` | - |

### `sp_phys_set_event_bus`

```sph
fn sp_phys_set_event_bus(&w: SpPhysicsWorld, bus: *SpEventBus)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `SpPhysicsWorld` | - |
| `bus` | `*SpEventBus` | - |

### `sp_phys_set_layer_collision`

```sph
fn sp_phys_set_layer_collision(w: *SpPhysicsWorld, layer_a: i32, layer_b: i32, enabled: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `layer_a` | `i32` | - |
| `layer_b` | `i32` | - |
| `enabled` | `bool` | - |

### `sp_phys_layers_can_collide`

```sph
fn sp_phys_layers_can_collide(w: *SpPhysicsWorld, a: *SpRigidBody2D, b: *SpRigidBody2D): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `a` | `*SpRigidBody2D` | - |
| `b` | `*SpRigidBody2D` | - |

**Returns:** `bool`

### `sp_phys_get_body`

```sph
fn sp_phys_get_body(w: *SpPhysicsWorld, id: SpBodyId): *SpRigidBody2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `id` | `SpBodyId` | - |

**Returns:** `*SpRigidBody2D`

### `sp_phys_body_sync_aabb`

```sph
fn sp_phys_body_sync_aabb(bp: *SpRigidBody2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bp` | `*SpRigidBody2D` | - |

### `sp_phys_create_body`

```sph
fn sp_phys_create_body(w: *SpPhysicsWorld, desc: *SpRigidBodyDesc, shape: *SpShape2D): SpBodyId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `desc` | `*SpRigidBodyDesc` | - |
| `shape` | `*SpShape2D` | - |

**Returns:** `SpBodyId`

### `sp_phys_destroy_body`

```sph
fn sp_phys_destroy_body(w: *SpPhysicsWorld, id: SpBodyId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `id` | `SpBodyId` | - |

**Returns:** `bool`

### `sp_phys_apply_force`

```sph
fn sp_phys_apply_force(w: *SpPhysicsWorld, id: SpBodyId, f: SpVec2)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `id` | `SpBodyId` | - |
| `f` | `SpVec2` | - |

### `sp_phys_apply_impulse`

```sph
fn sp_phys_apply_impulse(w: *SpPhysicsWorld, id: SpBodyId, imp: SpVec2)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `id` | `SpBodyId` | - |
| `imp` | `SpVec2` | - |

### `sp_phys_apply_torque`

```sph
fn sp_phys_apply_torque(w: *SpPhysicsWorld, id: SpBodyId, torque: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `id` | `SpBodyId` | - |
| `torque` | `f32` | - |

### `sp_phys_apply_angular_impulse`

```sph
fn sp_phys_apply_angular_impulse(w: *SpPhysicsWorld, id: SpBodyId, impulse: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `id` | `SpBodyId` | - |
| `impulse` | `f32` | - |

### `sp_phys_pair_exists`

```sph
fn sp_phys_pair_exists(pairs: *SpContactPair, count: i32, ia: i32, ga: i32, ib: i32, gb: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pairs` | `*SpContactPair` | - |
| `count` | `i32` | - |
| `ia` | `i32` | - |
| `ga` | `i32` | - |
| `ib` | `i32` | - |
| `gb` | `i32` | - |

**Returns:** `bool`

### `sp_phys_record_pair`

```sph
fn sp_phys_record_pair(w: *SpPhysicsWorld, ba: *SpRigidBody2D, bb: *SpRigidBody2D, is_trig: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `ba` | `*SpRigidBody2D` | - |
| `bb` | `*SpRigidBody2D` | - |
| `is_trig` | `bool` | - |

### `sp_phys_emit_pair_events`

```sph
fn sp_phys_emit_pair_events(w: *SpPhysicsWorld)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |

### `sp_phys_resolve_contact_vel`

```sph
fn sp_phys_resolve_contact_vel(ba: *SpRigidBody2D, bb: *SpRigidBody2D, m: *SpContactManifold)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ba` | `*SpRigidBody2D` | - |
| `bb` | `*SpRigidBody2D` | - |
| `m` | `*SpContactManifold` | - |

### `sp_phys_correct_position`

```sph
fn sp_phys_correct_position(ba: *SpRigidBody2D, bb: *SpRigidBody2D, m: *SpContactManifold)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ba` | `*SpRigidBody2D` | - |
| `bb` | `*SpRigidBody2D` | - |
| `m` | `*SpContactManifold` | - |

### `sp_phys_joint_world_anchor`

```sph
fn sp_phys_joint_world_anchor(b: *SpRigidBody2D, lx: f32, ly: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `*SpRigidBody2D` | - |
| `lx` | `f32` | - |
| `ly` | `f32` | - |

**Returns:** `SpVec2`

### `sp_phys_solve_joints`

```sph
fn sp_phys_solve_joints(w: *SpPhysicsWorld, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `dt` | `f32` | - |

### `sp_phys_step_single`

```sph
fn sp_phys_step_single(w: *SpPhysicsWorld, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `dt` | `f32` | - |

### `sp_phys_world_step`

```sph
fn sp_phys_world_step(w: *SpPhysicsWorld, frame_dt: f32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `frame_dt` | `f32` | - |

**Returns:** `i32`

### `sp_joint_desc_distance`

```sph
fn sp_joint_desc_distance(a: SpBodyId, b: SpBodyId, rest_len: f32): SpJointDesc
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpBodyId` | - |
| `b` | `SpBodyId` | - |
| `rest_len` | `f32` | - |

**Returns:** `SpJointDesc`

### `sp_joint_desc_revolute`

```sph
fn sp_joint_desc_revolute(a: SpBodyId, b: SpBodyId, anchor_a: SpVec2, anchor_b: SpVec2): SpJointDesc
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpBodyId` | - |
| `b` | `SpBodyId` | - |
| `anchor_a` | `SpVec2` | - |
| `anchor_b` | `SpVec2` | - |

**Returns:** `SpJointDesc`

### `sp_joint_desc_spring`

```sph
fn sp_joint_desc_spring(a: SpBodyId, b: SpBodyId, rest_len: f32, stiffness: f32, damping: f32): SpJointDesc
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpBodyId` | - |
| `b` | `SpBodyId` | - |
| `rest_len` | `f32` | - |
| `stiffness` | `f32` | - |
| `damping` | `f32` | - |

**Returns:** `SpJointDesc`

### `sp_joint_desc_fixed`

```sph
fn sp_joint_desc_fixed(a: SpBodyId, b: SpBodyId, ref_angle: f32): SpJointDesc
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpBodyId` | - |
| `b` | `SpBodyId` | - |
| `ref_angle` | `f32` | - |

**Returns:** `SpJointDesc`

### `sp_phys_create_joint`

```sph
fn sp_phys_create_joint(w: *SpPhysicsWorld, desc: *SpJointDesc): SpJointId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `desc` | `*SpJointDesc` | - |

**Returns:** `SpJointId`

### `sp_phys_destroy_joint`

```sph
fn sp_phys_destroy_joint(w: *SpPhysicsWorld, id: SpJointId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `id` | `SpJointId` | - |

**Returns:** `bool`

### `sp_raycast_hit_empty`

```sph
fn sp_raycast_hit_empty(): SpRaycastHit
```

**Returns:** `SpRaycastHit`

### `sp_ray_vs_aabb`

```sph
fn sp_ray_vs_aabb(ox: f32, oy: f32, rx: f32, ry: f32, box: *SpAABB, out_hit: *SpRaycastHit): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ox` | `f32` | - |
| `oy` | `f32` | - |
| `rx` | `f32` | - |
| `ry` | `f32` | - |
| `box` | `*SpAABB` | - |
| `out_hit` | `*SpRaycastHit` | - |

**Returns:** `bool`

### `sp_ray_vs_circle`

```sph
fn sp_ray_vs_circle(ox: f32, oy: f32, rx: f32, ry: f32, c: *SpCircle, out_hit: *SpRaycastHit): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ox` | `f32` | - |
| `oy` | `f32` | - |
| `rx` | `f32` | - |
| `ry` | `f32` | - |
| `c` | `*SpCircle` | - |
| `out_hit` | `*SpRaycastHit` | - |

**Returns:** `bool`

### `sp_ray_vs_poly`

```sph
fn sp_ray_vs_poly(ox: f32, oy: f32, rx: f32, ry: f32, wp: *SpWorldPoly, out_hit: *SpRaycastHit): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ox` | `f32` | - |
| `oy` | `f32` | - |
| `rx` | `f32` | - |
| `ry` | `f32` | - |
| `wp` | `*SpWorldPoly` | - |
| `out_hit` | `*SpRaycastHit` | - |

**Returns:** `bool`

### `sp_ray_vs_body`

```sph
fn sp_ray_vs_body(q: *SpRayQuery, bp: *SpRigidBody2D, out_hit: *SpRaycastHit): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `q` | `*SpRayQuery` | - |
| `bp` | `*SpRigidBody2D` | - |
| `out_hit` | `*SpRaycastHit` | - |

**Returns:** `bool`

### `sp_phys_raycast`

```sph
fn sp_phys_raycast(w: *SpPhysicsWorld, q: *SpRayQuery, out_hit: *SpRaycastHit): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `q` | `*SpRayQuery` | - |
| `out_hit` | `*SpRaycastHit` | - |

**Returns:** `bool`

### `sp_phys_raycast_all`

```sph
fn sp_phys_raycast_all(w: *SpPhysicsWorld, q: *SpRayQuery, out_list: *SpQueryHitList): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `q` | `*SpRayQuery` | - |
| `out_list` | `*SpQueryHitList` | - |

**Returns:** `i32`

### `sp_phys_point_query`

```sph
fn sp_phys_point_query(w: *SpPhysicsWorld, q: *SpPointQuery, out_list: *SpQueryBodyList): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `q` | `*SpPointQuery` | - |
| `out_list` | `*SpQueryBodyList` | - |

**Returns:** `i32`

### `sp_phys_overlap_shape`

```sph
fn sp_phys_overlap_shape(w: *SpPhysicsWorld, q: *SpOverlapQuery, out_list: *SpQueryBodyList): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `q` | `*SpOverlapQuery` | - |
| `out_list` | `*SpQueryBodyList` | - |

**Returns:** `i32`

### `sp_phys_closest_point`

```sph
fn sp_phys_closest_point(w: *SpPhysicsWorld, q: *SpPointQuery, out_hit: *SpRaycastHit): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `q` | `*SpPointQuery` | - |
| `out_hit` | `*SpRaycastHit` | - |

**Returns:** `bool`

### `sp_phys_sweep_aabb`

```sph
fn sp_phys_sweep_aabb(mover: *SpAABB, disp: *SpVec2, target: *SpAABB, out_res: *SpSweepResult): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mover` | `*SpAABB` | - |
| `disp` | `*SpVec2` | - |
| `target` | `*SpAABB` | - |
| `out_res` | `*SpSweepResult` | - |

**Returns:** `bool`

### `sp_phys_ccd_step_body`

```sph
fn sp_phys_ccd_step_body(w: *SpPhysicsWorld, id: SpBodyId, dt: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `w` | `*SpPhysicsWorld` | - |
| `id` | `SpBodyId` | - |
| `dt` | `f32` | - |

**Returns:** `bool`

### `sp_particle_config_default`

```sph
fn sp_particle_config_default(): SpParticleConfig
```

**Returns:** `SpParticleConfig`

### `sp_particle_inactive`

```sph
fn sp_particle_inactive(): SpParticle
```

**Returns:** `SpParticle`

### `sp_particle_create`

```sph
fn sp_particle_create(x: f32, y: f32, vx: f32, vy: f32, life: f32, color: i32): SpParticle
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `vx` | `f32` | - |
| `vy` | `f32` | - |
| `life` | `f32` | - |
| `color` | `i32` | - |

**Returns:** `SpParticle`

### `sp_particle_update`

```sph
fn sp_particle_update(p: SpParticle, cfg: SpParticleConfig, dt: f32): SpParticle
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `SpParticle` | - |
| `cfg` | `SpParticleConfig` | - |
| `dt` | `f32` | - |

**Returns:** `SpParticle`

### `sp_anim_clip_desc`

```sph
fn sp_anim_clip_desc(clip_id: i32, frame_count: i32, frame_duration: f32, start_x: i32, start_y: i32, frame_w: i32, frame_h: i32, stride_x: i32, looping: bool): SpAnimClipDesc
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `clip_id` | `i32` | - |
| `frame_count` | `i32` | - |
| `frame_duration` | `f32` | - |
| `start_x` | `i32` | - |
| `start_y` | `i32` | - |
| `frame_w` | `i32` | - |
| `frame_h` | `i32` | - |
| `stride_x` | `i32` | - |
| `looping` | `bool` | - |

**Returns:** `SpAnimClipDesc`

### `sp_anim_state_create`

```sph
fn sp_anim_state_create(initial_clip: i32): SpAnimState
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `initial_clip` | `i32` | - |

**Returns:** `SpAnimState`

### `sp_anim_play`

```sph
fn sp_anim_play(state: SpAnimState, clip_id: i32): SpAnimState
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `state` | `SpAnimState` | - |
| `clip_id` | `i32` | - |

**Returns:** `SpAnimState`

### `sp_anim_update_with_desc`

```sph
fn sp_anim_update_with_desc(state: SpAnimState, desc: SpAnimClipDesc, dt: f32): SpAnimState
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `state` | `SpAnimState` | - |
| `desc` | `SpAnimClipDesc` | - |
| `dt` | `f32` | - |

**Returns:** `SpAnimState`

### `sp_anim_get_frame_rect`

```sph
fn sp_anim_get_frame_rect(state: SpAnimState, desc: SpAnimClipDesc): SpRecti
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `state` | `SpAnimState` | - |
| `desc` | `SpAnimClipDesc` | - |

**Returns:** `SpRecti`

### `sp_anim_loop_once`

```sph
fn sp_anim_loop_once(): i32
```

**Returns:** `i32`

### `sp_anim_loop_repeat`

```sph
fn sp_anim_loop_repeat(): i32
```

**Returns:** `i32`

### `sp_anim_loop_pingpong`

```sph
fn sp_anim_loop_pingpong(): i32
```

**Returns:** `i32`

### `sp_anim_op_true`

```sph
fn sp_anim_op_true(): i32
```

**Returns:** `i32`

### `sp_anim_op_false`

```sph
fn sp_anim_op_false(): i32
```

**Returns:** `i32`

### `sp_anim_op_eq_i`

```sph
fn sp_anim_op_eq_i(): i32
```

**Returns:** `i32`

### `sp_anim_op_gt_f`

```sph
fn sp_anim_op_gt_f(): i32
```

**Returns:** `i32`

### `sp_anim_op_lt_f`

```sph
fn sp_anim_op_lt_f(): i32
```

**Returns:** `i32`

### `sp_anim_ctrl_create`

```sph
fn sp_anim_ctrl_create(max_clips: i32, max_states: i32, max_trans: i32): SpAnimController
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `max_clips` | `i32` | - |
| `max_states` | `i32` | - |
| `max_trans` | `i32` | - |

**Returns:** `SpAnimController`

### `sp_anim_ctrl_destroy`

```sph
fn sp_anim_ctrl_destroy(&ctrl: SpAnimController)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `SpAnimController` | - |

### `sp_anim_ctrl_set_event_bus`

```sph
fn sp_anim_ctrl_set_event_bus(ctrl: *SpAnimController, bus: *SpEventBus, owner: SpEntityId)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `bus` | `*SpEventBus` | - |
| `owner` | `SpEntityId` | - |

### `sp_anim_ctrl_add_clip`

```sph
fn sp_anim_ctrl_add_clip(ctrl: *SpAnimController, clip_id: i32, loop_mode: i32, sync_group: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `clip_id` | `i32` | - |
| `loop_mode` | `i32` | - |
| `sync_group` | `i32` | - |

**Returns:** `bool`

### `sp_anim_ctrl_add_frame`

```sph
fn sp_anim_ctrl_add_frame(ctrl: *SpAnimController, clip_id: i32, rect: SpRecti, duration: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `clip_id` | `i32` | - |
| `rect` | `SpRecti` | - |
| `duration` | `f32` | - |

**Returns:** `bool`

### `sp_anim_ctrl_set_frame_event`

```sph
fn sp_anim_ctrl_set_frame_event(ctrl: *SpAnimController, clip_id: i32, frame_idx: i32, event_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `clip_id` | `i32` | - |
| `frame_idx` | `i32` | - |
| `event_id` | `i32` | - |

### `sp_anim_ctrl_add_state`

```sph
fn sp_anim_ctrl_add_state(ctrl: *SpAnimController, state_id: i32, clip_id: i32, speed_mult: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `state_id` | `i32` | - |
| `clip_id` | `i32` | - |
| `speed_mult` | `f32` | - |

**Returns:** `bool`

### `sp_anim_ctrl_add_transition`

```sph
fn sp_anim_ctrl_add_transition(ctrl: *SpAnimController, trans: *SpAnimTransition): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `trans` | `*SpAnimTransition` | - |

**Returns:** `bool`

### `sp_anim_ctrl_set_bool`

```sph
fn sp_anim_ctrl_set_bool(ctrl: *SpAnimController, idx: i32, val: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `idx` | `i32` | - |
| `val` | `bool` | - |

### `sp_anim_ctrl_set_i32`

```sph
fn sp_anim_ctrl_set_i32(ctrl: *SpAnimController, idx: i32, val: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `idx` | `i32` | - |
| `val` | `i32` | - |

### `sp_anim_ctrl_set_f32`

```sph
fn sp_anim_ctrl_set_f32(ctrl: *SpAnimController, idx: i32, val: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `idx` | `i32` | - |
| `val` | `f32` | - |

### `sp_anim_ctrl_enter_state`

```sph
fn sp_anim_ctrl_enter_state(ctrl: *SpAnimController, to_state: i32, crossfade: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `to_state` | `i32` | - |
| `crossfade` | `f32` | - |

### `sp_anim_eval_trans`

```sph
fn sp_anim_eval_trans(ctrl: *SpAnimController, tp: *SpAnimTransition): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `tp` | `*SpAnimTransition` | - |

**Returns:** `bool`

### `sp_anim_emit_frame_ev`

```sph
fn sp_anim_emit_frame_ev(ctrl: *SpAnimController, ev_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `ev_id` | `i32` | - |

### `sp_anim_ctrl_update`

```sph
fn sp_anim_ctrl_update(ctrl: *SpAnimController, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |
| `dt` | `f32` | - |

### `sp_anim_ctrl_current_rect`

```sph
fn sp_anim_ctrl_current_rect(ctrl: *SpAnimController): SpRecti
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctrl` | `*SpAnimController` | - |

**Returns:** `SpRecti`

### `sp_skeleton_create`

```sph
fn sp_skeleton_create(max_bones: i32): SpSkeleton2D
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `max_bones` | `i32` | - |

**Returns:** `SpSkeleton2D`

### `sp_skeleton_destroy`

```sph
fn sp_skeleton_destroy(&sk: SpSkeleton2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sk` | `SpSkeleton2D` | - |

### `sp_skeleton_add_bone`

```sph
fn sp_skeleton_add_bone(sk: *SpSkeleton2D, parent_idx: i32, lx: f32, ly: f32, lrot: f32, len: f32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sk` | `*SpSkeleton2D` | - |
| `parent_idx` | `i32` | - |
| `lx` | `f32` | - |
| `ly` | `f32` | - |
| `lrot` | `f32` | - |
| `len` | `f32` | - |

**Returns:** `i32`

### `sp_skeleton_solve_fk`

```sph
fn sp_skeleton_solve_fk(sk: *SpSkeleton2D, root_x: f32, root_y: f32, root_rot: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sk` | `*SpSkeleton2D` | - |
| `root_x` | `f32` | - |
| `root_y` | `f32` | - |
| `root_rot` | `f32` | - |

### `sp_byte_buf_empty`

```sph
fn sp_byte_buf_empty(): SpByteBuf
```

**Returns:** `SpByteBuf`

### `sp_byte_buf_create`

```sph
fn sp_byte_buf_create(cap: i64): SpByteBuf
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cap` | `i64` | - |

**Returns:** `SpByteBuf`

### `sp_byte_buf_destroy`

```sph
fn sp_byte_buf_destroy(&buf: SpByteBuf)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpByteBuf` | - |

### `sp_byte_buf_from_file`

```sph
fn sp_byte_buf_from_file(path: string): SpByteBuf
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |

**Returns:** `SpByteBuf`

### `sp_byte_buf_write_file`

```sph
fn sp_byte_buf_write_file(buf: *SpByteBuf, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_byte_buf_append_u8`

```sph
fn sp_byte_buf_append_u8(buf: *SpByteBuf, val: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |
| `val` | `i32` | - |

### `sp_byte_reader_make`

```sph
fn sp_byte_reader_make(buf: *SpByteBuf): SpByteReader
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |

**Returns:** `SpByteReader`

### `sp_br_remaining`

```sph
fn sp_br_remaining(r: *SpByteReader): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `*SpByteReader` | - |

**Returns:** `i64`

### `sp_br_u8`

```sph
fn sp_br_u8(r: *SpByteReader): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `*SpByteReader` | - |

**Returns:** `i32`

### `sp_br_u16_le`

```sph
fn sp_br_u16_le(r: *SpByteReader): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `*SpByteReader` | - |

**Returns:** `i32`

### `sp_br_u16_be`

```sph
fn sp_br_u16_be(r: *SpByteReader): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `*SpByteReader` | - |

**Returns:** `i32`

### `sp_br_i32_le`

```sph
fn sp_br_i32_le(r: *SpByteReader): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `*SpByteReader` | - |

**Returns:** `i32`

### `sp_br_u32_be`

```sph
fn sp_br_u32_be(r: *SpByteReader): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `*SpByteReader` | - |

**Returns:** `i64`

### `sp_br_skip`

```sph
fn sp_br_skip(r: *SpByteReader, count: i64)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `r` | `*SpByteReader` | - |
| `count` | `i64` | - |

### `sp_decoded_audio_empty`

```sph
fn sp_decoded_audio_empty(): SpDecodedAudio
```

**Returns:** `SpDecodedAudio`

### `sp_decoded_audio_free`

```sph
fn sp_decoded_audio_free(&a: SpDecodedAudio)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpDecodedAudio` | - |

### `sp_wav_tag_match`

```sph
fn sp_wav_tag_match(buf: *SpByteBuf, off: i64, c0: i32, c1: i32, c2: i32, c3: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |
| `off` | `i64` | - |
| `c0` | `i32` | - |
| `c1` | `i32` | - |
| `c2` | `i32` | - |
| `c3` | `i32` | - |

**Returns:** `bool`

### `sp_decode_wav`

```sph
fn sp_decode_wav(buf: *SpByteBuf): SpDecodedAudio
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |

**Returns:** `SpDecodedAudio`

### `sp_decode_audio_file`

```sph
fn sp_decode_audio_file(path: string): SpDecodedAudio
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |

**Returns:** `SpDecodedAudio`

### `sp_audio_bus_master`

```sph
fn sp_audio_bus_master(): i32
```

**Returns:** `i32`

### `sp_audio_bus_music`

```sph
fn sp_audio_bus_music(): i32
```

**Returns:** `i32`

### `sp_audio_bus_sfx`

```sph
fn sp_audio_bus_sfx(): i32
```

**Returns:** `i32`

### `sp_audio_bus_ui`

```sph
fn sp_audio_bus_ui(): i32
```

**Returns:** `i32`

### `sp_acmd_none`

```sph
fn sp_acmd_none(): i32
```

**Returns:** `i32`

### `sp_acmd_play`

```sph
fn sp_acmd_play(): i32
```

**Returns:** `i32`

### `sp_acmd_stop`

```sph
fn sp_acmd_stop(): i32
```

**Returns:** `i32`

### `sp_acmd_bus_vol`

```sph
fn sp_acmd_bus_vol(): i32
```

**Returns:** `i32`

### `sp_acmd_voice_pan`

```sph
fn sp_acmd_voice_pan(): i32
```

**Returns:** `i32`

### `sp_acmd_voice_pitch`

```sph
fn sp_acmd_voice_pitch(): i32
```

**Returns:** `i32`

### `sp_acmd_voice_fade`

```sph
fn sp_acmd_voice_fade(): i32
```

**Returns:** `i32`

### `sp_audio_mixer_create`

```sph
fn sp_audio_mixer_create(sample_rate: i32, max_voices: i32): SpAudioMixer
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sample_rate` | `i32` | - |
| `max_voices` | `i32` | - |

**Returns:** `SpAudioMixer`

### `sp_audio_mixer_open_winmm`

```sph
fn sp_audio_mixer_open_winmm(m: *SpAudioMixer): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |

**Returns:** `bool`

### `sp_audio_mixer_destroy`

```sph
fn sp_audio_mixer_destroy(&m: SpAudioMixer)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `SpAudioMixer` | - |

### `sp_audio_push_cmd`

```sph
fn sp_audio_push_cmd(m: *SpAudioMixer, cmd: *SpAudioCmd): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |
| `cmd` | `*SpAudioCmd` | - |

**Returns:** `bool`

### `sp_audio_alloc_voice`

```sph
fn sp_audio_alloc_voice(m: *SpAudioMixer): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |

**Returns:** `i32`

### `sp_audio_play`

```sph
fn sp_audio_play(m: *SpAudioMixer, audio: *SpDecodedAudio, bus: i32, vol: f32, pan: f32, pitch: f32, looping: bool): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |
| `audio` | `*SpDecodedAudio` | - |
| `bus` | `i32` | - |
| `vol` | `f32` | - |
| `pan` | `f32` | - |
| `pitch` | `f32` | - |
| `looping` | `bool` | - |

**Returns:** `i32`

### `sp_audio_set_listener`

```sph
fn sp_audio_set_listener(m: *SpAudioMixer, x: f32, y: f32, max_dist: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `max_dist` | `f32` | - |

### `sp_audio_play_2d`

```sph
fn sp_audio_play_2d(m: *SpAudioMixer, audio: *SpDecodedAudio, wx: f32, wy: f32, vol: f32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |
| `audio` | `*SpDecodedAudio` | - |
| `wx` | `f32` | - |
| `wy` | `f32` | - |
| `vol` | `f32` | - |

**Returns:** `i32`

### `sp_audio_stop_voice`

```sph
fn sp_audio_stop_voice(m: *SpAudioMixer, voice_idx: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |
| `voice_idx` | `i32` | - |

### `sp_audio_set_bus_volume`

```sph
fn sp_audio_set_bus_volume(m: *SpAudioMixer, bus: i32, vol: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |
| `bus` | `i32` | - |
| `vol` | `f32` | - |

### `sp_audio_fade_voice`

```sph
fn sp_audio_fade_voice(m: *SpAudioMixer, voice_idx: i32, target: f32, duration: f32, stop_at_zero: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |
| `voice_idx` | `i32` | - |
| `target` | `f32` | - |
| `duration` | `f32` | - |
| `stop_at_zero` | `bool` | - |

### `sp_audio_drain_cmds`

```sph
fn sp_audio_drain_cmds(m: *SpAudioMixer)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |

### `sp_audio_read_pcm16`

```sph
fn sp_audio_read_pcm16(samples: *void, frame_idx: i32, channels: i32, ch: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `samples` | `*void` | - |
| `frame_idx` | `i32` | - |
| `channels` | `i32` | - |
| `ch` | `i32` | - |

**Returns:** `f32`

### `sp_audio_mixer_render_frames`

```sph
fn sp_audio_mixer_render_frames(m: *SpAudioMixer, out_stereo_pcm: *void, frame_count: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |
| `out_stereo_pcm` | `*void` | - |
| `frame_count` | `i32` | - |

### `sp_audio_mixer_poll_winmm`

```sph
fn sp_audio_mixer_poll_winmm(m: *SpAudioMixer)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `m` | `*SpAudioMixer` | - |

### `sp_gamepad_empty`

```sph
fn sp_gamepad_empty(): SpGamepadState
```

**Returns:** `SpGamepadState`

### `sp_gamepad_apply_deadzone`

```sph
fn sp_gamepad_apply_deadzone(raw_0_65535: i32, deadzone: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `raw_0_65535` | `i32` | - |
| `deadzone` | `f32` | - |

**Returns:** `f32`

### `sp_gamepad_poll`

```sph
fn sp_gamepad_poll(pad: *SpGamepadState, pad_idx: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pad` | `*SpGamepadState` | - |
| `pad_idx` | `i32` | - |

### `sp_gamepad_is_down`

```sph
fn sp_gamepad_is_down(pad: *SpGamepadState, btn_idx: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pad` | `*SpGamepadState` | - |
| `btn_idx` | `i32` | - |

**Returns:** `bool`

### `sp_gamepad_just_pressed`

```sph
fn sp_gamepad_just_pressed(pad: *SpGamepadState, btn_idx: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pad` | `*SpGamepadState` | - |
| `btn_idx` | `i32` | - |

**Returns:** `bool`

### `sp_bind_none`

```sph
fn sp_bind_none(): i32
```

**Returns:** `i32`

### `sp_bind_key`

```sph
fn sp_bind_key(): i32
```

**Returns:** `i32`

### `sp_bind_mouse_btn`

```sph
fn sp_bind_mouse_btn(): i32
```

**Returns:** `i32`

### `sp_bind_gamepad_btn`

```sph
fn sp_bind_gamepad_btn(): i32
```

**Returns:** `i32`

### `sp_bind_gamepad_axis`

```sph
fn sp_bind_gamepad_axis(): i32
```

**Returns:** `i32`

### `sp_input_sys_create`

```sph
fn sp_input_sys_create(max_actions: i32, max_bindings: i32): SpInputSystem
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `max_actions` | `i32` | - |
| `max_bindings` | `i32` | - |

**Returns:** `SpInputSystem`

### `sp_input_sys_destroy`

```sph
fn sp_input_sys_destroy(&sys: SpInputSystem)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `SpInputSystem` | - |

### `sp_input_set_event_bus`

```sph
fn sp_input_set_event_bus(sys: *SpInputSystem, bus: *SpEventBus)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `bus` | `*SpEventBus` | - |

### `sp_input_register_action`

```sph
fn sp_input_register_action(sys: *SpInputSystem, action_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |

**Returns:** `bool`

### `sp_input_add_binding`

```sph
fn sp_input_add_binding(sys: *SpInputSystem, b: *SpInputBinding): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `b` | `*SpInputBinding` | - |

**Returns:** `bool`

### `sp_input_bind_key`

```sph
fn sp_input_bind_key(sys: *SpInputSystem, action_id: i32, vk: i32, scale: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |
| `vk` | `i32` | - |
| `scale` | `f32` | - |

**Returns:** `bool`

### `sp_input_bind_gamepad_btn`

```sph
fn sp_input_bind_gamepad_btn(sys: *SpInputSystem, action_id: i32, pad_idx: i32, btn: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |
| `pad_idx` | `i32` | - |
| `btn` | `i32` | - |

**Returns:** `bool`

### `sp_input_bind_gamepad_axis`

```sph
fn sp_input_bind_gamepad_axis(sys: *SpInputSystem, action_id: i32, pad_idx: i32, axis_idx: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |
| `pad_idx` | `i32` | - |
| `axis_idx` | `i32` | - |

**Returns:** `bool`

### `sp_input_rebind_key`

```sph
fn sp_input_rebind_key(sys: *SpInputSystem, action_id: i32, old_vk: i32, new_vk: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |
| `old_vk` | `i32` | - |
| `new_vk` | `i32` | - |

**Returns:** `bool`

### `sp_input_eval`

```sph
fn sp_input_eval(sys: *SpInputSystem)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |

### `sp_input_poll`

```sph
fn sp_input_poll(sys: *SpInputSystem, win: SpWindow, canvas_handle: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `win` | `SpWindow` | - |
| `canvas_handle` | `*void` | - |

### `sp_input_is_down`

```sph
fn sp_input_is_down(sys: *SpInputSystem, action_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |

**Returns:** `bool`

### `sp_input_just_pressed`

```sph
fn sp_input_just_pressed(sys: *SpInputSystem, action_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |

**Returns:** `bool`

### `sp_input_just_released`

```sph
fn sp_input_just_released(sys: *SpInputSystem, action_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |

**Returns:** `bool`

### `sp_input_axis_value`

```sph
fn sp_input_axis_value(sys: *SpInputSystem, action_id: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `action_id` | `i32` | - |

**Returns:** `f32`

### `sp_input_save_profile`

```sph
fn sp_input_save_profile(sys: *SpInputSystem, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_input_load_profile`

```sph
fn sp_input_load_profile(sys: *SpInputSystem, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sys` | `*SpInputSystem` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_comp_transform`

```sph
fn sp_comp_transform(): i32
```

**Returns:** `i32`

### `sp_comp_sprite`

```sph
fn sp_comp_sprite(): i32
```

**Returns:** `i32`

### `sp_comp_rigidbody`

```sph
fn sp_comp_rigidbody(): i32
```

**Returns:** `i32`

### `sp_comp_collider`

```sph
fn sp_comp_collider(): i32
```

**Returns:** `i32`

### `sp_comp_animator`

```sph
fn sp_comp_animator(): i32
```

**Returns:** `i32`

### `sp_comp_audio`

```sph
fn sp_comp_audio(): i32
```

**Returns:** `i32`

### `sp_comp_emitter`

```sph
fn sp_comp_emitter(): i32
```

**Returns:** `i32`

### `sp_comp_camera`

```sph
fn sp_comp_camera(): i32
```

**Returns:** `i32`

### `sp_comp_max_types`

```sph
fn sp_comp_max_types(): i32
```

**Returns:** `i32`

### `sp_comp_bit`

```sph
fn sp_comp_bit(comp_id: i32): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `comp_id` | `i32` | - |

**Returns:** `i64`

### `sp_body_static`

```sph
fn sp_body_static(): i32
```

**Returns:** `i32`

### `sp_body_dynamic`

```sph
fn sp_body_dynamic(): i32
```

**Returns:** `i32`

### `sp_body_kinematic`

```sph
fn sp_body_kinematic(): i32
```

**Returns:** `i32`

### `sp_shape_aabb`

```sph
fn sp_shape_aabb(): i32
```

**Returns:** `i32`

### `sp_shape_circle`

```sph
fn sp_shape_circle(): i32
```

**Returns:** `i32`

### `sp_transform_comp_default`

```sph
fn sp_transform_comp_default(): SpTransformComp
```

**Returns:** `SpTransformComp`

### `sp_sprite_comp_default`

```sph
fn sp_sprite_comp_default(tex_id: i32, src: SpRecti): SpSpriteComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex_id` | `i32` | - |
| `src` | `SpRecti` | - |

**Returns:** `SpSpriteComp`

### `sp_rigidbody_comp_default`

```sph
fn sp_rigidbody_comp_default(kind: i32, mass: f32): SpRigidBodyComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `kind` | `i32` | - |
| `mass` | `f32` | - |

**Returns:** `SpRigidBodyComp`

### `sp_collider_comp_aabb`

```sph
fn sp_collider_comp_aabb(ox: f32, oy: f32, w: f32, h: f32, trigger: bool): SpColliderComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ox` | `f32` | - |
| `oy` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |
| `trigger` | `bool` | - |

**Returns:** `SpColliderComp`

### `sp_mem_zero`

```sph
fn sp_mem_zero(dst: *u8, bytes: i64)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `dst` | `*u8` | - |
| `bytes` | `i64` | - |

### `sp_mem_copy`

```sph
fn sp_mem_copy(dst: *u8, src: *u8, bytes: i64)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `dst` | `*u8` | - |
| `src` | `*u8` | - |
| `bytes` | `i64` | - |

### `sp_pool_init`

```sph
fn sp_pool_init(pool_ptr: *SpComponentPool, comp_id: i32, elem_size: i32, max_ent: i32, name: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pool_ptr` | `*SpComponentPool` | - |
| `comp_id` | `i32` | - |
| `elem_size` | `i32` | - |
| `max_ent` | `i32` | - |
| `name` | `string` | - |

### `sp_pool_destroy`

```sph
fn sp_pool_destroy(pool_ptr: *SpComponentPool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pool_ptr` | `*SpComponentPool` | - |

### `sp_ecs_pool_ptr`

```sph
fn sp_ecs_pool_ptr(ecs: SpEcsWorld, comp_id: i32): *SpComponentPool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `comp_id` | `i32` | - |

**Returns:** `*SpComponentPool`

### `sp_ecs_register_component_at`

```sph
fn sp_ecs_register_component_at(&ecs: SpEcsWorld, comp_id: i32, elem_size: i32, name: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `comp_id` | `i32` | - |
| `elem_size` | `i32` | - |
| `name` | `string` | - |

**Returns:** `bool`

### `sp_ecs_register_component`

```sph
fn sp_ecs_register_component(&ecs: SpEcsWorld, elem_size: i32, name: string): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `elem_size` | `i32` | - |
| `name` | `string` | - |

**Returns:** `i32`

### `sp_ecs_create`

```sph
fn sp_ecs_create(max_entities: i32): SpEcsWorld
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `max_entities` | `i32` | - |

**Returns:** `SpEcsWorld`

### `sp_ecs_destroy`

```sph
fn sp_ecs_destroy(&ecs: SpEcsWorld)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |

### `sp_ecs_add_lifecycle_handler`

```sph
fn sp_ecs_add_lifecycle_handler(&ecs: SpEcsWorld, handler: SpCompLifecycleHandler): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `handler` | `SpCompLifecycleHandler` | - |

**Returns:** `bool`

### `sp_ecs_notify_lifecycle`

```sph
fn sp_ecs_notify_lifecycle(ecs: SpEcsWorld, kind: i32, id: SpEntityId, comp_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `kind` | `i32` | - |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |

### `sp_ecs_get_or_create_archetype`

```sph
fn sp_ecs_get_or_create_archetype(&ecs: SpEcsWorld, sig: i64): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `sig` | `i64` | - |

**Returns:** `i32`

### `sp_ecs_move_entity_archetype`

```sph
fn sp_ecs_move_entity_archetype(&ecs: SpEcsWorld, slot: i32, new_sig: i64)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `slot` | `i32` | - |
| `new_sig` | `i64` | - |

### `sp_ecs_create_entity`

```sph
fn sp_ecs_create_entity(&ecs: SpEcsWorld, name: string): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `name` | `string` | - |

**Returns:** `SpEntityId`

### `sp_ecs_is_alive`

```sph
fn sp_ecs_is_alive(ecs: SpEcsWorld, id: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_ecs_get_signature`

```sph
fn sp_ecs_get_signature(ecs: SpEcsWorld, id: SpEntityId): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `i64`

### `sp_ecs_has_component`

```sph
fn sp_ecs_has_component(ecs: SpEcsWorld, id: SpEntityId, comp_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |

**Returns:** `bool`

### `sp_ecs_get_raw_ptr`

```sph
fn sp_ecs_get_raw_ptr(ecs: SpEcsWorld, id: SpEntityId, comp_id: i32): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |

**Returns:** `*void`

### `sp_ecs_attach_raw`

```sph
fn sp_ecs_attach_raw(&ecs: SpEcsWorld, id: SpEntityId, comp_id: i32, src_ptr: *void): *void
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |
| `src_ptr` | `*void` | - |

**Returns:** `*void`

### `sp_ecs_detach_slot`

```sph
fn sp_ecs_detach_slot(&ecs: SpEcsWorld, slot: i32, gen: i32, comp_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `slot` | `i32` | - |
| `gen` | `i32` | - |
| `comp_id` | `i32` | - |

**Returns:** `bool`

### `sp_ecs_detach`

```sph
fn sp_ecs_detach(&ecs: SpEcsWorld, id: SpEntityId, comp_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |

**Returns:** `bool`

### `sp_ecs_set_comp_enabled`

```sph
fn sp_ecs_set_comp_enabled(&ecs: SpEcsWorld, id: SpEntityId, comp_id: i32, enabled: bool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |
| `enabled` | `bool` | - |

### `sp_ecs_is_comp_enabled`

```sph
fn sp_ecs_is_comp_enabled(ecs: SpEcsWorld, id: SpEntityId, comp_id: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |

**Returns:** `bool`

### `sp_ecs_destroy_entity`

```sph
fn sp_ecs_destroy_entity(&ecs: SpEcsWorld, id: SpEntityId)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

### `sp_ecs_strip_slot_components`

```sph
fn sp_ecs_strip_slot_components(&ecs: SpEcsWorld, slot: i32, gen: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `slot` | `i32` | - |
| `gen` | `i32` | - |

### `sp_ecs_destroy_subtree_now`

```sph
fn sp_ecs_destroy_subtree_now(&ecs: SpEcsWorld, slot: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `slot` | `i32` | - |

**Returns:** `i32`

### `sp_ecs_flush_destroyed`

```sph
fn sp_ecs_flush_destroyed(&ecs: SpEcsWorld): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |

**Returns:** `i32`

### `sp_ecs_clear_non_persistent`

```sph
fn sp_ecs_clear_non_persistent(&ecs: SpEcsWorld): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |

**Returns:** `i32`

### `sp_ecs_query_mask`

```sph
fn sp_ecs_query_mask(ecs: SpEcsWorld, required_mask: i64, out_ids: *SpEntityId, max_out: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `required_mask` | `i64` | - |
| `out_ids` | `*SpEntityId` | - |
| `max_out` | `i32` | - |

**Returns:** `i32`

### `sp_ecs_add_transform`

```sph
fn sp_ecs_add_transform(&ecs: SpEcsWorld, id: SpEntityId, comp: SpTransformComp): *SpTransformComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp` | `SpTransformComp` | - |

**Returns:** `*SpTransformComp`

### `sp_ecs_get_transform`

```sph
fn sp_ecs_get_transform(ecs: SpEcsWorld, id: SpEntityId): *SpTransformComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*SpTransformComp`

### `sp_ecs_add_sprite`

```sph
fn sp_ecs_add_sprite(&ecs: SpEcsWorld, id: SpEntityId, comp: SpSpriteComp): *SpSpriteComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp` | `SpSpriteComp` | - |

**Returns:** `*SpSpriteComp`

### `sp_ecs_get_sprite`

```sph
fn sp_ecs_get_sprite(ecs: SpEcsWorld, id: SpEntityId): *SpSpriteComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*SpSpriteComp`

### `sp_ecs_add_rigidbody`

```sph
fn sp_ecs_add_rigidbody(&ecs: SpEcsWorld, id: SpEntityId, comp: SpRigidBodyComp): *SpRigidBodyComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp` | `SpRigidBodyComp` | - |

**Returns:** `*SpRigidBodyComp`

### `sp_ecs_get_rigidbody`

```sph
fn sp_ecs_get_rigidbody(ecs: SpEcsWorld, id: SpEntityId): *SpRigidBodyComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*SpRigidBodyComp`

### `sp_ecs_add_collider`

```sph
fn sp_ecs_add_collider(&ecs: SpEcsWorld, id: SpEntityId, comp: SpColliderComp): *SpColliderComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp` | `SpColliderComp` | - |

**Returns:** `*SpColliderComp`

### `sp_ecs_get_collider`

```sph
fn sp_ecs_get_collider(ecs: SpEcsWorld, id: SpEntityId): *SpColliderComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*SpColliderComp`

### `sp_ecs_add_animator`

```sph
fn sp_ecs_add_animator(&ecs: SpEcsWorld, id: SpEntityId, comp: SpAnimatorComp): *SpAnimatorComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp` | `SpAnimatorComp` | - |

**Returns:** `*SpAnimatorComp`

### `sp_ecs_get_animator`

```sph
fn sp_ecs_get_animator(ecs: SpEcsWorld, id: SpEntityId): *SpAnimatorComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*SpAnimatorComp`

### `sp_ecs_add_audio`

```sph
fn sp_ecs_add_audio(&ecs: SpEcsWorld, id: SpEntityId, comp: SpAudioSourceComp): *SpAudioSourceComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp` | `SpAudioSourceComp` | - |

**Returns:** `*SpAudioSourceComp`

### `sp_ecs_get_audio`

```sph
fn sp_ecs_get_audio(ecs: SpEcsWorld, id: SpEntityId): *SpAudioSourceComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*SpAudioSourceComp`

### `sp_ecs_add_emitter`

```sph
fn sp_ecs_add_emitter(&ecs: SpEcsWorld, id: SpEntityId, comp: SpParticleEmitterComp): *SpParticleEmitterComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp` | `SpParticleEmitterComp` | - |

**Returns:** `*SpParticleEmitterComp`

### `sp_ecs_get_emitter`

```sph
fn sp_ecs_get_emitter(ecs: SpEcsWorld, id: SpEntityId): *SpParticleEmitterComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*SpParticleEmitterComp`

### `sp_ecs_add_camera`

```sph
fn sp_ecs_add_camera(&ecs: SpEcsWorld, id: SpEntityId, comp: SpCameraComp): *SpCameraComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `comp` | `SpCameraComp` | - |

**Returns:** `*SpCameraComp`

### `sp_ecs_get_camera`

```sph
fn sp_ecs_get_camera(ecs: SpEcsWorld, id: SpEntityId): *SpCameraComp
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

**Returns:** `*SpCameraComp`

### `sp_xform_mark_dirty_slot`

```sph
fn sp_xform_mark_dirty_slot(&ecs: SpEcsWorld, slot: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `slot` | `i32` | - |

### `sp_xform_mark_dirty`

```sph
fn sp_xform_mark_dirty(&ecs: SpEcsWorld, id: SpEntityId)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

### `sp_xform_set_parent`

```sph
fn sp_xform_set_parent(&ecs: SpEcsWorld, child: SpEntityId, parent: SpEntityId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `child` | `SpEntityId` | - |
| `parent` | `SpEntityId` | - |

**Returns:** `bool`

### `sp_xform_set_local_pos`

```sph
fn sp_xform_set_local_pos(&ecs: SpEcsWorld, id: SpEntityId, pos: SpVec2)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `pos` | `SpVec2` | - |

### `sp_xform_set_local_rot`

```sph
fn sp_xform_set_local_rot(&ecs: SpEcsWorld, id: SpEntityId, rot_rad: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `rot_rad` | `f32` | - |

### `sp_xform_set_local_scale`

```sph
fn sp_xform_set_local_scale(&ecs: SpEcsWorld, id: SpEntityId, scale: SpVec2)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `scale` | `SpVec2` | - |

### `sp_xform_sync_recursive`

```sph
fn sp_xform_sync_recursive(&ecs: SpEcsWorld, slot: i32, parent_has_xf: bool, p_mat: SpMat3, p_rot: f32, p_sx: f32, p_sy: f32, force_dirty: bool): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `slot` | `i32` | - |
| `parent_has_xf` | `bool` | - |
| `p_mat` | `SpMat3` | - |
| `p_rot` | `f32` | - |
| `p_sx` | `f32` | - |
| `p_sy` | `f32` | - |
| `force_dirty` | `bool` | - |

**Returns:** `i32`

### `sp_xform_sync_hierarchy`

```sph
fn sp_xform_sync_hierarchy(&ecs: SpEcsWorld): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |

**Returns:** `i32`

### `sp_xform_sync_entity_chain`

```sph
fn sp_xform_sync_entity_chain(&ecs: SpEcsWorld, id: SpEntityId)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |

### `sp_xform_get_world`

```sph
fn sp_xform_get_world(&ecs: SpEcsWorld, id: SpEntityId, &out_xf: SpTransformComp): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `id` | `SpEntityId` | - |
| `out_xf` | `SpTransformComp` | - |

**Returns:** `bool`

### `sp_scene_str_eq`

```sph
fn sp_scene_str_eq(a: string, b: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `string` | - |
| `b` | `string` | - |

**Returns:** `bool`

### `sp_scene_mgr_create`

```sph
fn sp_scene_mgr_create(max_scenes: i32): SpSceneManager
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `max_scenes` | `i32` | - |

**Returns:** `SpSceneManager`

### `sp_scene_unload_slot`

```sph
fn sp_scene_unload_slot(&mgr: SpSceneManager, slot: i32, env: *SpSceneEnv)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `slot` | `i32` | - |
| `env` | `*SpSceneEnv` | - |

### `sp_scene_mgr_destroy`

```sph
fn sp_scene_mgr_destroy(&mgr: SpSceneManager, env: *SpSceneEnv)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `env` | `*SpSceneEnv` | - |

### `sp_scene_find_slot`

```sph
fn sp_scene_find_slot(mgr: SpSceneManager, name: string): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `name` | `string` | - |

**Returns:** `i32`

### `sp_scene_register`

```sph
fn sp_scene_register(&mgr: SpSceneManager, name: string, scene: SpScene): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `name` | `string` | - |
| `scene` | `SpScene` | - |

**Returns:** `i32`

### `sp_scene_activate_slot`

```sph
fn sp_scene_activate_slot(&mgr: SpSceneManager, slot: i32, env: *SpSceneEnv): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `slot` | `i32` | - |
| `env` | `*SpSceneEnv` | - |

**Returns:** `bool`

### `sp_scene_commit_switch`

```sph
fn sp_scene_commit_switch(&mgr: SpSceneManager, next_slot: i32, env: *SpSceneEnv): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `next_slot` | `i32` | - |
| `env` | `*SpSceneEnv` | - |

**Returns:** `bool`

### `sp_scene_request_switch`

```sph
fn sp_scene_request_switch(&mgr: SpSceneManager, name: string, transition_secs: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `name` | `string` | - |
| `transition_secs` | `f32` | - |

**Returns:** `bool`

### `sp_scene_push`

```sph
fn sp_scene_push(&mgr: SpSceneManager, name: string, env: *SpSceneEnv): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `name` | `string` | - |
| `env` | `*SpSceneEnv` | - |

**Returns:** `bool`

### `sp_scene_pop`

```sph
fn sp_scene_pop(&mgr: SpSceneManager, env: *SpSceneEnv): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `env` | `*SpSceneEnv` | - |

**Returns:** `bool`

### `sp_scene_active_slot`

```sph
fn sp_scene_active_slot(&mgr: SpSceneManager): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |

**Returns:** `i32`

### `sp_scene_step_transition`

```sph
fn sp_scene_step_transition(&mgr: SpSceneManager, env: *SpSceneEnv, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `env` | `*SpSceneEnv` | - |
| `dt` | `f32` | - |

### `sp_scene_update`

```sph
fn sp_scene_update(&mgr: SpSceneManager, env: *SpSceneEnv, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `env` | `*SpSceneEnv` | - |
| `dt` | `f32` | - |

### `sp_scene_render`

```sph
fn sp_scene_render(&mgr: SpSceneManager, env: *SpSceneEnv)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpSceneManager` | - |
| `env` | `*SpSceneEnv` | - |

### `sp_sio_write_line`

```sph
fn sp_sio_write_line(buf: SpFmtBuf, stream: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `stream` | `*void` | - |

### `sp_sio_append_entity_name`

```sph
fn sp_sio_append_entity_name(&buf: SpFmtBuf, tbl: *SpObjectTable, id: SpEntityId)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `SpFmtBuf` | - |
| `tbl` | `*SpObjectTable` | - |
| `id` | `SpEntityId` | - |

### `sp_scene_save_file`

```sph
fn sp_scene_save_file(ecs: SpEcsWorld, scene_name: string, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `scene_name` | `string` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_sio_cstr_len`

```sph
fn sp_sio_cstr_len(ptr: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |

**Returns:** `i32`

### `sp_sio_field_bounds`

```sph
fn sp_sio_field_bounds(ptr: *void, line_len: i32, field_idx: i32, &out_start: i32, &out_end: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |
| `line_len` | `i32` | - |
| `field_idx` | `i32` | - |
| `out_start` | `i32` | - |
| `out_end` | `i32` | - |

**Returns:** `bool`

### `sp_sio_field_eq`

```sph
fn sp_sio_field_eq(ptr: *void, s: i32, e: i32, lit: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |
| `s` | `i32` | - |
| `e` | `i32` | - |
| `lit` | `string` | - |

**Returns:** `bool`

### `sp_sio_parse_i32`

```sph
fn sp_sio_parse_i32(ptr: *void, s: i32, e: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |
| `s` | `i32` | - |
| `e` | `i32` | - |

**Returns:** `i32`

### `sp_sio_parse_f32`

```sph
fn sp_sio_parse_f32(ptr: *void, s: i32, e: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |
| `s` | `i32` | - |
| `e` | `i32` | - |

**Returns:** `f32`

### `sp_sio_field_i32`

```sph
fn sp_sio_field_i32(ptr: *void, line_len: i32, field_idx: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |
| `line_len` | `i32` | - |
| `field_idx` | `i32` | - |

**Returns:** `i32`

### `sp_sio_field_f32`

```sph
fn sp_sio_field_f32(ptr: *void, line_len: i32, field_idx: i32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ptr` | `*void` | - |
| `line_len` | `i32` | - |
| `field_idx` | `i32` | - |

**Returns:** `f32`

### `sp_sio_copy_name_slice`

```sph
fn sp_sio_copy_name_slice(names_ptr: *u8, slot: i32, line_ptr: *void, s: i32, e: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `names_ptr` | `*u8` | - |
| `slot` | `i32` | - |
| `line_ptr` | `*void` | - |
| `s` | `i32` | - |
| `e` | `i32` | - |

### `sp_sio_read_id`

```sph
fn sp_sio_read_id(id_map: *SpEntityId, slot: i32): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `id_map` | `*SpEntityId` | - |
| `slot` | `i32` | - |

**Returns:** `SpEntityId`

### `sp_scene_load_file`

```sph
fn sp_scene_load_file(&ecs: SpEcsWorld, path: string, &out_scene_name: SpFmtBuf): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ecs` | `SpEcsWorld` | - |
| `path` | `string` | - |
| `out_scene_name` | `SpFmtBuf` | - |

**Returns:** `bool`

### `sp_decoded_image_empty`

```sph
fn sp_decoded_image_empty(): SpDecodedImage
```

**Returns:** `SpDecodedImage`

### `sp_decoded_image_free`

```sph
fn sp_decoded_image_free(&img: SpDecodedImage)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `img` | `SpDecodedImage` | - |

### `sp_pack_argb`

```sph
fn sp_pack_argb(a: i32, r: i32, g: i32, b: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `i32` | - |
| `r` | `i32` | - |
| `g` | `i32` | - |
| `b` | `i32` | - |

**Returns:** `i32`

### `sp_decode_bmp`

```sph
fn sp_decode_bmp(buf: *SpByteBuf): SpDecodedImage
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |

**Returns:** `SpDecodedImage`

### `sp_encode_bmp_file`

```sph
fn sp_encode_bmp_file(path: string, width: i32, height: i32, pixels: *i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `pixels` | `*i32` | - |

**Returns:** `bool`

### `sp_decode_tga`

```sph
fn sp_decode_tga(buf: *SpByteBuf): SpDecodedImage
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |

**Returns:** `SpDecodedImage`

### `sp_bit_fill`

```sph
fn sp_bit_fill(br: *SpBitReader, need: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `br` | `*SpBitReader` | - |
| `need` | `i32` | - |

### `sp_bit_read`

```sph
fn sp_bit_read(br: *SpBitReader, n: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `br` | `*SpBitReader` | - |
| `n` | `i32` | - |

**Returns:** `i32`

### `sp_bit_align_byte`

```sph
fn sp_bit_align_byte(br: *SpBitReader)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `br` | `*SpBitReader` | - |

### `sp_huff_create`

```sph
fn sp_huff_create(max_syms: i32): SpHuffTree
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `max_syms` | `i32` | - |

**Returns:** `SpHuffTree`

### `sp_huff_destroy`

```sph
fn sp_huff_destroy(&t: SpHuffTree)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `SpHuffTree` | - |

### `sp_huff_build`

```sph
fn sp_huff_build(t: *SpHuffTree, lengths: *i32, num_syms: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `t` | `*SpHuffTree` | - |
| `lengths` | `*i32` | - |
| `num_syms` | `i32` | - |

### `sp_huff_decode`

```sph
fn sp_huff_decode(br: *SpBitReader, t: *SpHuffTree): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `br` | `*SpBitReader` | - |
| `t` | `*SpHuffTree` | - |

**Returns:** `i32`

### `sp_deflate_len_base`

```sph
fn sp_deflate_len_base(sym: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sym` | `i32` | - |

**Returns:** `i32`

### `sp_deflate_len_extra`

```sph
fn sp_deflate_len_extra(sym: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sym` | `i32` | - |

**Returns:** `i32`

### `sp_deflate_dist_base`

```sph
fn sp_deflate_dist_base(sym: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sym` | `i32` | - |

**Returns:** `i32`

### `sp_deflate_dist_extra`

```sph
fn sp_deflate_dist_extra(sym: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `sym` | `i32` | - |

**Returns:** `i32`

### `sp_deflate_cl_order`

```sph
fn sp_deflate_cl_order(idx: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `idx` | `i32` | - |

**Returns:** `i32`

### `sp_inflate_zlib`

```sph
fn sp_inflate_zlib(src: *SpByteBuf, expected_out: i64): SpByteBuf
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `src` | `*SpByteBuf` | - |
| `expected_out` | `i64` | - |

**Returns:** `SpByteBuf`

### `sp_png_paeth`

```sph
fn sp_png_paeth(a: i32, b: i32, c: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `i32` | - |
| `b` | `i32` | - |
| `c` | `i32` | - |

**Returns:** `i32`

### `sp_decode_png`

```sph
fn sp_decode_png(buf: *SpByteBuf): SpDecodedImage
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |

**Returns:** `SpDecodedImage`

### `sp_decode_image_bytes`

```sph
fn sp_decode_image_bytes(buf: *SpByteBuf): SpDecodedImage
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |

**Returns:** `SpDecodedImage`

### `sp_decode_image_file`

```sph
fn sp_decode_image_file(path: string): SpDecodedImage
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |

**Returns:** `SpDecodedImage`

### `sp_bfont_empty`

```sph
fn sp_bfont_empty(): SpBitmapFont
```

**Returns:** `SpBitmapFont`

### `sp_bfont_destroy`

```sph
fn sp_bfont_destroy(&f: SpBitmapFont)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `f` | `SpBitmapFont` | - |

### `sp_bfont_from_grid`

```sph
fn sp_bfont_from_grid(tex_id: i32, cell_w: i32, cell_h: i32, cols: i32, first_char: i32, char_count: i32): SpBitmapFont
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex_id` | `i32` | - |
| `cell_w` | `i32` | - |
| `cell_h` | `i32` | - |
| `cols` | `i32` | - |
| `first_char` | `i32` | - |
| `char_count` | `i32` | - |

**Returns:** `SpBitmapFont`

### `sp_fnt_find_kv_i32`

```sph
fn sp_fnt_find_kv_i32(d: *void, line_start: i64, line_end: i64, k0: i32, k1: i32, k2: i32, klen: i32, def_val: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `d` | `*void` | - |
| `line_start` | `i64` | - |
| `line_end` | `i64` | - |
| `k0` | `i32` | - |
| `k1` | `i32` | - |
| `k2` | `i32` | - |
| `klen` | `i32` | - |
| `def_val` | `i32` | - |

**Returns:** `i32`

### `sp_bfont_parse_fnt`

```sph
fn sp_bfont_parse_fnt(buf: *SpByteBuf, tex_id: i32): SpBitmapFont
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |
| `tex_id` | `i32` | - |

**Returns:** `SpBitmapFont`

### `sp_bfont_get_glyph`

```sph
fn sp_bfont_get_glyph(font: *SpBitmapFont, ch: i32): *SpGlyphMetric
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `font` | `*SpBitmapFont` | - |
| `ch` | `i32` | - |

**Returns:** `*SpGlyphMetric`

### `sp_bfont_measure_text`

```sph
fn sp_bfont_measure_text(font: *SpBitmapFont, text: string): SpVec2i
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `font` | `*SpBitmapFont` | - |
| `text` | `string` | - |

**Returns:** `SpVec2i`

### `sp_sheet_empty`

```sph
fn sp_sheet_empty(): SpSpriteSheetAsset
```

**Returns:** `SpSpriteSheetAsset`

### `sp_sheet_create`

```sph
fn sp_sheet_create(tex_id: i32, cap: i32): SpSpriteSheetAsset
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tex_id` | `i32` | - |
| `cap` | `i32` | - |

**Returns:** `SpSpriteSheetAsset`

### `sp_sheet_destroy`

```sph
fn sp_sheet_destroy(&s: SpSpriteSheetAsset)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `SpSpriteSheetAsset` | - |

### `sp_sheet_add_grid`

```sph
fn sp_sheet_add_grid(s: *SpSpriteSheetAsset, cols: i32, rows: i32, cell_w: i32, cell_h: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*SpSpriteSheetAsset` | - |
| `cols` | `i32` | - |
| `rows` | `i32` | - |
| `cell_w` | `i32` | - |
| `cell_h` | `i32` | - |

**Returns:** `i32`

### `sp_sheet_get_region`

```sph
fn sp_sheet_get_region(s: *SpSpriteSheetAsset, idx: i32): SpAtlasRegion
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*SpSpriteSheetAsset` | - |
| `idx` | `i32` | - |

**Returns:** `SpAtlasRegion`

### `sp_anim_def_empty`

```sph
fn sp_anim_def_empty(): SpAnimDefAsset
```

**Returns:** `SpAnimDefAsset`

### `sp_anim_def_destroy`

```sph
fn sp_anim_def_destroy(&a: SpAnimDefAsset)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpAnimDefAsset` | - |

### `sp_anim_def_parse`

```sph
fn sp_anim_def_parse(buf: *SpByteBuf): SpAnimDefAsset
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `buf` | `*SpByteBuf` | - |

**Returns:** `SpAnimDefAsset`

### `sp_shader_source_load`

```sph
fn sp_shader_source_load(path: string): SpShaderSourceAsset
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |

**Returns:** `SpShaderSourceAsset`

### `sp_shader_source_destroy`

```sph
fn sp_shader_source_destroy(&s: SpShaderSourceAsset)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `SpShaderSourceAsset` | - |

### `sp_asset_none`

```sph
fn sp_asset_none(): i32
```

**Returns:** `i32`

### `sp_asset_texture`

```sph
fn sp_asset_texture(): i32
```

**Returns:** `i32`

### `sp_asset_audio`

```sph
fn sp_asset_audio(): i32
```

**Returns:** `i32`

### `sp_asset_font`

```sph
fn sp_asset_font(): i32
```

**Returns:** `i32`

### `sp_asset_spritesheet`

```sph
fn sp_asset_spritesheet(): i32
```

**Returns:** `i32`

### `sp_asset_anim`

```sph
fn sp_asset_anim(): i32
```

**Returns:** `i32`

### `sp_asset_shader`

```sph
fn sp_asset_shader(): i32
```

**Returns:** `i32`

### `sp_asset_text`

```sph
fn sp_asset_text(): i32
```

**Returns:** `i32`

### `sp_asset_handle_null`

```sph
fn sp_asset_handle_null(): SpAssetHandle
```

**Returns:** `SpAssetHandle`

### `sp_asset_normalize_path`

```sph
fn sp_asset_normalize_path(src: string, dst_256: *void, out_len: *i32): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `src` | `string` | - |
| `dst_256` | `*void` | - |
| `out_len` | `*i32` | - |

**Returns:** `i64`

### `sp_asset_paths_equal`

```sph
fn sp_asset_paths_equal(a: *void, alen: i32, b: *void, blen: i32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `*void` | - |
| `alen` | `i32` | - |
| `b` | `*void` | - |
| `blen` | `i32` | - |

**Returns:** `bool`

### `sp_asset_get_mtime`

```sph
fn sp_asset_get_mtime(path: string): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `path` | `string` | - |

**Returns:** `i64`

### `sp_asset_make_placeholder_img`

```sph
fn sp_asset_make_placeholder_img(): SpDecodedImage
```

**Returns:** `SpDecodedImage`

### `sp_asset_free_payload`

```sph
fn sp_asset_free_payload(kind: i32, ptr: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `kind` | `i32` | - |
| `ptr` | `*void` | - |

### `sp_asset_mgr_create`

```sph
fn sp_asset_mgr_create(capacity: i32, budget_bytes: i64): SpAssetManager
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |
| `budget_bytes` | `i64` | - |

**Returns:** `SpAssetManager`

### `sp_asset_flush_deferred`

```sph
fn sp_asset_flush_deferred(mgr: *SpAssetManager)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |

### `sp_asset_mgr_destroy`

```sph
fn sp_asset_mgr_destroy(&mgr: SpAssetManager)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `SpAssetManager` | - |

### `sp_asset_get_slot`

```sph
fn sp_asset_get_slot(mgr: *SpAssetManager, h: SpAssetHandle): *SpAssetSlot
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `h` | `SpAssetHandle` | - |

**Returns:** `*SpAssetSlot`

### `sp_asset_find_slot_by_path`

```sph
fn sp_asset_find_slot_by_path(mgr: *SpAssetManager, path: string, kind: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `path` | `string` | - |
| `kind` | `i32` | - |

**Returns:** `i32`

### `sp_asset_handle_from_slot1`

```sph
fn sp_asset_handle_from_slot1(mgr: *SpAssetManager, slot1: i32): SpAssetHandle
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `slot1` | `i32` | - |

**Returns:** `SpAssetHandle`

### `sp_asset_retain`

```sph
fn sp_asset_retain(mgr: *SpAssetManager, h: SpAssetHandle): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `h` | `SpAssetHandle` | - |

**Returns:** `bool`

### `sp_asset_alloc_slot`

```sph
fn sp_asset_alloc_slot(mgr: *SpAssetManager, path: string, kind: i32): *SpAssetSlot
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `path` | `string` | - |
| `kind` | `i32` | - |

**Returns:** `*SpAssetSlot`

### `sp_asset_release`

```sph
fn sp_asset_release(mgr: *SpAssetManager, h: SpAssetHandle): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `h` | `SpAssetHandle` | - |

**Returns:** `bool`

### `sp_asset_add_dep`

```sph
fn sp_asset_add_dep(mgr: *SpAssetManager, parent: SpAssetHandle, child: SpAssetHandle): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `parent` | `SpAssetHandle` | - |
| `child` | `SpAssetHandle` | - |

**Returns:** `bool`

### `sp_asset_load_texture`

```sph
fn sp_asset_load_texture(mgr: *SpAssetManager, path: string): SpAssetHandle
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `path` | `string` | - |

**Returns:** `SpAssetHandle`

### `sp_asset_load_audio`

```sph
fn sp_asset_load_audio(mgr: *SpAssetManager, path: string): SpAssetHandle
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `path` | `string` | - |

**Returns:** `SpAssetHandle`

### `sp_asset_load_anim_def`

```sph
fn sp_asset_load_anim_def(mgr: *SpAssetManager, path: string): SpAssetHandle
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `path` | `string` | - |

**Returns:** `SpAssetHandle`

### `sp_asset_load_text`

```sph
fn sp_asset_load_text(mgr: *SpAssetManager, path: string): SpAssetHandle
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `path` | `string` | - |

**Returns:** `SpAssetHandle`

### `sp_asset_get_image`

```sph
fn sp_asset_get_image(mgr: *SpAssetManager, h: SpAssetHandle): *SpDecodedImage
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `h` | `SpAssetHandle` | - |

**Returns:** `*SpDecodedImage`

### `sp_asset_get_audio`

```sph
fn sp_asset_get_audio(mgr: *SpAssetManager, h: SpAssetHandle): *SpDecodedAudio
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `h` | `SpAssetHandle` | - |

**Returns:** `*SpDecodedAudio`

### `sp_asset_get_anim_def`

```sph
fn sp_asset_get_anim_def(mgr: *SpAssetManager, h: SpAssetHandle): *SpAnimDefAsset
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `h` | `SpAssetHandle` | - |

**Returns:** `*SpAnimDefAsset`

### `sp_asset_get_text`

```sph
fn sp_asset_get_text(mgr: *SpAssetManager, h: SpAssetHandle): *SpByteBuf
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `h` | `SpAssetHandle` | - |

**Returns:** `*SpByteBuf`

### `sp_asset_enable_hot_reload`

```sph
fn sp_asset_enable_hot_reload(mgr: *SpAssetManager, enabled: bool, poll_interval: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `enabled` | `bool` | - |
| `poll_interval` | `i32` | - |

### `sp_asset_queue_deferred_free`

```sph
fn sp_asset_queue_deferred_free(mgr: *SpAssetManager, kind: i32, ptr: *void)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `kind` | `i32` | - |
| `ptr` | `*void` | - |

### `sp_asset_hot_reload_slot`

```sph
fn sp_asset_hot_reload_slot(mgr: *SpAssetManager, sp: *SpAssetSlot, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `sp` | `*SpAssetSlot` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_asset_poll_hot_reload`

```sph
fn sp_asset_poll_hot_reload(mgr: *SpAssetManager, watched_handle: SpAssetHandle, watched_path: string): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpAssetManager` | - |
| `watched_handle` | `SpAssetHandle` | - |
| `watched_path` | `string` | - |

**Returns:** `i32`

### `sp_particle_pool_create`

```sph
fn sp_particle_pool_create(capacity: i32): SpParticlePool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |

**Returns:** `SpParticlePool`

### `sp_particle_pool_destroy`

```sph
fn sp_particle_pool_destroy(&p: SpParticlePool)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `SpParticlePool` | - |

### `sp_emitter_default`

```sph
fn sp_emitter_default(x: f32, y: f32): SpParticleEmitter
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |

**Returns:** `SpParticleEmitter`

### `sp_emitter_rand_01`

```sph
fn sp_emitter_rand_01(em: *SpParticleEmitter): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `em` | `*SpParticleEmitter` | - |

**Returns:** `f32`

### `sp_emitter_spawn_one`

```sph
fn sp_emitter_spawn_one(pool: *SpParticlePool, em: *SpParticleEmitter): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pool` | `*SpParticlePool` | - |
| `em` | `*SpParticleEmitter` | - |

**Returns:** `bool`

### `sp_emitter_burst`

```sph
fn sp_emitter_burst(pool: *SpParticlePool, em: *SpParticleEmitter, count: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pool` | `*SpParticlePool` | - |
| `em` | `*SpParticleEmitter` | - |
| `count` | `i32` | - |

**Returns:** `i32`

### `sp_emitter_update`

```sph
fn sp_emitter_update(pool: *SpParticlePool, em: *SpParticleEmitter, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pool` | `*SpParticlePool` | - |
| `em` | `*SpParticleEmitter` | - |
| `dt` | `f32` | - |

### `sp_particle_pool_update_simd`

```sph
fn sp_particle_pool_update_simd(pool: *SpParticlePool, em: *SpParticleEmitter, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pool` | `*SpParticlePool` | - |
| `em` | `*SpParticleEmitter` | - |
| `dt` | `f32` | - |

### `sp_pow_approx`

```sph
fn sp_pow_approx(base: f32, exp: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `base` | `f32` | - |
| `exp` | `f32` | - |

**Returns:** `f32`

### `sp_particle_pool_render`

```sph
fn sp_particle_pool_render(pool: *SpParticlePool, batch: *SpSpriteBatch, em: *SpParticleEmitter)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pool` | `*SpParticlePool` | - |
| `batch` | `*SpSpriteBatch` | - |
| `em` | `*SpParticleEmitter` | - |

### `sp_tmap_layer_bg`

```sph
fn sp_tmap_layer_bg(): i32
```

**Returns:** `i32`

### `sp_tmap_layer_collision`

```sph
fn sp_tmap_layer_collision(): i32
```

**Returns:** `i32`

### `sp_tmap_layer_fg`

```sph
fn sp_tmap_layer_fg(): i32
```

**Returns:** `i32`

### `sp_tmap_layer_meta`

```sph
fn sp_tmap_layer_meta(): i32
```

**Returns:** `i32`

### `sp_tilemap_create`

```sph
fn sp_tilemap_create(cols: i32, rows: i32, tile_w: i32, tile_h: i32, tex_id: i32, ts_cols: i32): SpTilemap
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cols` | `i32` | - |
| `rows` | `i32` | - |
| `tile_w` | `i32` | - |
| `tile_h` | `i32` | - |
| `tex_id` | `i32` | - |
| `ts_cols` | `i32` | - |

**Returns:** `SpTilemap`

### `sp_tilemap_destroy`

```sph
fn sp_tilemap_destroy(&tm: SpTilemap)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `SpTilemap` | - |

### `sp_tilemap_get`

```sph
fn sp_tilemap_get(tm: *SpTilemap, layer: i32, col: i32, row: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `*SpTilemap` | - |
| `layer` | `i32` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |

**Returns:** `i32`

### `sp_tilemap_set`

```sph
fn sp_tilemap_set(tm: *SpTilemap, layer: i32, col: i32, row: i32, tile_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `*SpTilemap` | - |
| `layer` | `i32` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |
| `tile_id` | `i32` | - |

### `sp_tilemap_autotile_mask4`

```sph
fn sp_tilemap_autotile_mask4(tm: *SpTilemap, layer: i32, col: i32, row: i32, target_id: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `*SpTilemap` | - |
| `layer` | `i32` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |
| `target_id` | `i32` | - |

**Returns:** `i32`

### `sp_tilemap_autotile_mask8`

```sph
fn sp_tilemap_autotile_mask8(tm: *SpTilemap, layer: i32, col: i32, row: i32, target_id: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `*SpTilemap` | - |
| `layer` | `i32` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |
| `target_id` | `i32` | - |

**Returns:** `i32`

### `sp_tilemap_add_anim_tile`

```sph
fn sp_tilemap_add_anim_tile(tm: *SpTilemap, base_tile: i32, frame_count: i32, frame_dur: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `*SpTilemap` | - |
| `base_tile` | `i32` | - |
| `frame_count` | `i32` | - |
| `frame_dur` | `f32` | - |

### `sp_tilemap_update`

```sph
fn sp_tilemap_update(tm: *SpTilemap, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `*SpTilemap` | - |
| `dt` | `f32` | - |

### `sp_tilemap_resolve_tile`

```sph
fn sp_tilemap_resolve_tile(tm: *SpTilemap, tile_id: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `*SpTilemap` | - |
| `tile_id` | `i32` | - |

**Returns:** `i32`

### `sp_tilemap_render_layer`

```sph
fn sp_tilemap_render_layer(tm: *SpTilemap, batch: *SpSpriteBatch, layer: i32, view_rect: SpRect): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `tm` | `*SpTilemap` | - |
| `batch` | `*SpSpriteBatch` | - |
| `layer` | `i32` | - |
| `view_rect` | `SpRect` | - |

**Returns:** `i32`

### `sp_prefab_override_none`

```sph
fn sp_prefab_override_none(): SpPrefabOverride
```

**Returns:** `SpPrefabOverride`

### `sp_prefab_reg_create`

```sph
fn sp_prefab_reg_create(capacity: i32): SpPrefabRegistry
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |

**Returns:** `SpPrefabRegistry`

### `sp_prefab_reg_destroy`

```sph
fn sp_prefab_reg_destroy(&reg: SpPrefabRegistry)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `reg` | `SpPrefabRegistry` | - |

### `sp_prefab_get`

```sph
fn sp_prefab_get(reg: *SpPrefabRegistry, id: i32): *SpPrefabDef
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `reg` | `*SpPrefabRegistry` | - |
| `id` | `i32` | - |

**Returns:** `*SpPrefabDef`

### `sp_prefab_define`

```sph
fn sp_prefab_define(reg: *SpPrefabRegistry, id: i32, tag: i32, layer: i32): *SpPrefabDef
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `reg` | `*SpPrefabRegistry` | - |
| `id` | `i32` | - |
| `tag` | `i32` | - |
| `layer` | `i32` | - |

**Returns:** `*SpPrefabDef`

### `sp_prefab_add_child`

```sph
fn sp_prefab_add_child(reg: *SpPrefabRegistry, parent_id: i32, child_id: i32, ox: f32, oy: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `reg` | `*SpPrefabRegistry` | - |
| `parent_id` | `i32` | - |
| `child_id` | `i32` | - |
| `ox` | `f32` | - |
| `oy` | `f32` | - |

**Returns:** `bool`

### `sp_prefab_inst_rec`

```sph
fn sp_prefab_inst_rec(args: *SpPrefabInstArgs, id: i32, parent_eid: SpEntityId, depth: i32): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `args` | `*SpPrefabInstArgs` | - |
| `id` | `i32` | - |
| `parent_eid` | `SpEntityId` | - |
| `depth` | `i32` | - |

**Returns:** `SpEntityId`

### `sp_prefab_instantiate`

```sph
fn sp_prefab_instantiate(reg: *SpPrefabRegistry, &ecs: SpEcsWorld, id: i32, ov: *SpPrefabOverride): SpEntityId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `reg` | `*SpPrefabRegistry` | - |
| `ecs` | `SpEcsWorld` | - |
| `id` | `i32` | - |
| `ov` | `*SpPrefabOverride` | - |

**Returns:** `SpEntityId`

### `sp_ai_fsm_create`

```sph
fn sp_ai_fsm_create(initial_state: i32): SpAiFsm
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `initial_state` | `i32` | - |

**Returns:** `SpAiFsm`

### `sp_ai_fsm_set`

```sph
fn sp_ai_fsm_set(&fsm: SpAiFsm, next_state: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `fsm` | `SpAiFsm` | - |
| `next_state` | `i32` | - |

### `sp_ai_fsm_tick`

```sph
fn sp_ai_fsm_tick(&fsm: SpAiFsm, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `fsm` | `SpAiFsm` | - |
| `dt` | `f32` | - |

### `sp_bt_failure`

```sph
fn sp_bt_failure(): i32
```

**Returns:** `i32`

### `sp_bt_success`

```sph
fn sp_bt_success(): i32
```

**Returns:** `i32`

### `sp_bt_running`

```sph
fn sp_bt_running(): i32
```

**Returns:** `i32`

### `sp_bt_node_sequence`

```sph
fn sp_bt_node_sequence(): i32
```

**Returns:** `i32`

### `sp_bt_node_selector`

```sph
fn sp_bt_node_selector(): i32
```

**Returns:** `i32`

### `sp_bt_node_inverter`

```sph
fn sp_bt_node_inverter(): i32
```

**Returns:** `i32`

### `sp_bt_node_leaf`

```sph
fn sp_bt_node_leaf(): i32
```

**Returns:** `i32`

### `sp_bt_create`

```sph
fn sp_bt_create(capacity: i32): SpBehaviorTree
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |

**Returns:** `SpBehaviorTree`

### `sp_bt_destroy`

```sph
fn sp_bt_destroy(&bt: SpBehaviorTree)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bt` | `SpBehaviorTree` | - |

### `sp_bt_add_node`

```sph
fn sp_bt_add_node(bt: *SpBehaviorTree, kind: i32, leaf_id: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bt` | `*SpBehaviorTree` | - |
| `kind` | `i32` | - |
| `leaf_id` | `i32` | - |

**Returns:** `i32`

### `sp_bt_add_child`

```sph
fn sp_bt_add_child(bt: *SpBehaviorTree, parent_idx: i32, child_idx: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bt` | `*SpBehaviorTree` | - |
| `parent_idx` | `i32` | - |
| `child_idx` | `i32` | - |

### `sp_bt_tick_node`

```sph
fn sp_bt_tick_node(bt: *SpBehaviorTree, idx_and_depth: i32, ev: SpBtLeafEval): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bt` | `*SpBehaviorTree` | - |
| `idx_and_depth` | `i32` | - |
| `ev` | `SpBtLeafEval` | - |

**Returns:** `i32`

### `sp_bt_tick`

```sph
fn sp_bt_tick(bt: *SpBehaviorTree, root_idx: i32, ev: SpBtLeafEval): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `bt` | `*SpBehaviorTree` | - |
| `root_idx` | `i32` | - |
| `ev` | `SpBtLeafEval` | - |

**Returns:** `i32`

### `sp_ai_utility_best`

```sph
fn sp_ai_utility_best(scores: *f32, count: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `scores` | `*f32` | - |
| `count` | `i32` | - |

**Returns:** `i32`

### `sp_steer_seek`

```sph
fn sp_steer_seek(pos: SpVec2, target: SpVec2, max_speed: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pos` | `SpVec2` | - |
| `target` | `SpVec2` | - |
| `max_speed` | `f32` | - |

**Returns:** `SpVec2`

### `sp_steer_seek_ptr`

```sph
fn sp_steer_seek_ptr(pos: *SpVec2, target: *SpVec2, max_speed: f32, out: *SpVec2)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pos` | `*SpVec2` | - |
| `target` | `*SpVec2` | - |
| `max_speed` | `f32` | - |
| `out` | `*SpVec2` | - |

### `sp_steer_force_ptr`

```sph
fn sp_steer_force_ptr(desired: *SpVec2, vel: *SpVec2, out: *SpVec2)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `desired` | `*SpVec2` | - |
| `vel` | `*SpVec2` | - |
| `out` | `*SpVec2` | - |

### `sp_steer_flee`

```sph
fn sp_steer_flee(pos: SpVec2, threat: SpVec2, max_speed: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pos` | `SpVec2` | - |
| `threat` | `SpVec2` | - |
| `max_speed` | `f32` | - |

**Returns:** `SpVec2`

### `sp_steer_arrive`

```sph
fn sp_steer_arrive(pos: SpVec2, target: SpVec2, max_speed: f32, slow_radius: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pos` | `SpVec2` | - |
| `target` | `SpVec2` | - |
| `max_speed` | `f32` | - |
| `slow_radius` | `f32` | - |

**Returns:** `SpVec2`

### `sp_steer_force`

```sph
fn sp_steer_force(desired: SpVec2, vel: SpVec2): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `desired` | `SpVec2` | - |
| `vel` | `SpVec2` | - |

**Returns:** `SpVec2`

### `sp_steer_wander`

```sph
fn sp_steer_wander(vel: SpVec2, wander_angle: f32, circle_dist: f32, circle_rad: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `vel` | `SpVec2` | - |
| `wander_angle` | `f32` | - |
| `circle_dist` | `f32` | - |
| `circle_rad` | `f32` | - |

**Returns:** `SpVec2`

### `sp_steer_avoid`

```sph
fn sp_steer_avoid(pos: SpVec2, obstacle: SpVec2, avoid_radius: f32, max_force: f32): SpVec2
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `pos` | `SpVec2` | - |
| `obstacle` | `SpVec2` | - |
| `avoid_radius` | `f32` | - |
| `max_force` | `f32` | - |

**Returns:** `SpVec2`

### `sp_ai_in_radius`

```sph
fn sp_ai_in_radius(ax: f32, ay: f32, bx: f32, by: f32, radius: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ax` | `f32` | - |
| `ay` | `f32` | - |
| `bx` | `f32` | - |
| `by` | `f32` | - |
| `radius` | `f32` | - |

**Returns:** `bool`

### `sp_nav_grid_create`

```sph
fn sp_nav_grid_create(cols: i32, rows: i32, cell_size: f32): SpNavGrid
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cols` | `i32` | - |
| `rows` | `i32` | - |
| `cell_size` | `f32` | - |

**Returns:** `SpNavGrid`

### `sp_nav_grid_destroy`

```sph
fn sp_nav_grid_destroy(&g: SpNavGrid)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `g` | `SpNavGrid` | - |

### `sp_nav_path_create`

```sph
fn sp_nav_path_create(cap: i32): SpNavPath
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cap` | `i32` | - |

**Returns:** `SpNavPath`

### `sp_nav_path_destroy`

```sph
fn sp_nav_path_destroy(&p: SpNavPath)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `p` | `SpNavPath` | - |

### `sp_nav_set_cost`

```sph
fn sp_nav_set_cost(g: *SpNavGrid, col: i32, row: i32, cost: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `g` | `*SpNavGrid` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |
| `cost` | `i32` | - |

### `sp_nav_get_cost`

```sph
fn sp_nav_get_cost(g: *SpNavGrid, col: i32, row: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `g` | `*SpNavGrid` | - |
| `col` | `i32` | - |
| `row` | `i32` | - |

**Returns:** `i32`

### `sp_nav_heap_push`

```sph
fn sp_nav_heap_push(g: *SpNavGrid, heap_sz: *i32, item: SpVec2i)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `g` | `*SpNavGrid` | - |
| `heap_sz` | `*i32` | - |
| `item` | `SpVec2i` | - |

### `sp_nav_heap_pop`

```sph
fn sp_nav_heap_pop(g: *SpNavGrid, heap_sz: *i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `g` | `*SpNavGrid` | - |
| `heap_sz` | `*i32` | - |

**Returns:** `i32`

### `sp_nav_find_path`

```sph
fn sp_nav_find_path(g: *SpNavGrid, q: *SpNavQuery, out_path: *SpNavPath): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `g` | `*SpNavGrid` | - |
| `q` | `*SpNavQuery` | - |
| `out_path` | `*SpNavPath` | - |

**Returns:** `bool`

### `sp_nav_los`

```sph
fn sp_nav_los(g: *SpNavGrid, a: *SpVec2, b: *SpVec2): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `g` | `*SpNavGrid` | - |
| `a` | `*SpVec2` | - |
| `b` | `*SpVec2` | - |

**Returns:** `bool`

### `sp_nav_smooth_path`

```sph
fn sp_nav_smooth_path(g: *SpNavGrid, p: *SpNavPath)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `g` | `*SpNavGrid` | - |
| `p` | `*SpNavPath` | - |

### `sp_save_current_version`

```sph
fn sp_save_current_version(): i32
```

**Returns:** `i32`

### `sp_save_hash_key`

```sph
fn sp_save_hash_key(k: string): i64
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `k` | `string` | - |

**Returns:** `i64`

### `sp_save_doc_create`

```sph
fn sp_save_doc_create(capacity: i32): SpSaveDoc
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |

**Returns:** `SpSaveDoc`

### `sp_save_doc_destroy`

```sph
fn sp_save_doc_destroy(&doc: SpSaveDoc)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `doc` | `SpSaveDoc` | - |

### `sp_save_set_i32`

```sph
fn sp_save_set_i32(doc: *SpSaveDoc, key: string, val: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `doc` | `*SpSaveDoc` | - |
| `key` | `string` | - |
| `val` | `i32` | - |

### `sp_save_set_f32`

```sph
fn sp_save_set_f32(doc: *SpSaveDoc, key: string, val: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `doc` | `*SpSaveDoc` | - |
| `key` | `string` | - |
| `val` | `f32` | - |

### `sp_save_get_i32`

```sph
fn sp_save_get_i32(doc: *SpSaveDoc, key: string, def_val: i32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `doc` | `*SpSaveDoc` | - |
| `key` | `string` | - |
| `def_val` | `i32` | - |

**Returns:** `i32`

### `sp_save_get_f32`

```sph
fn sp_save_get_f32(doc: *SpSaveDoc, key: string, def_val: f32): f32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `doc` | `*SpSaveDoc` | - |
| `key` | `string` | - |
| `def_val` | `f32` | - |

**Returns:** `f32`

### `sp_save_push_i32`

```sph
fn sp_save_push_i32(b: *SpByteBuf, v: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `*SpByteBuf` | - |
| `v` | `i32` | - |

### `sp_save_push_i64`

```sph
fn sp_save_push_i64(b: *SpByteBuf, v: i64)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `b` | `*SpByteBuf` | - |
| `v` | `i64` | - |

### `sp_save_write_atomic`

```sph
fn sp_save_write_atomic(doc: *SpSaveDoc, path: string, tmp_path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `doc` | `*SpSaveDoc` | - |
| `path` | `string` | - |
| `tmp_path` | `string` | - |

**Returns:** `bool`

### `sp_save_migrate`

```sph
fn sp_save_migrate(doc: *SpSaveDoc)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `doc` | `*SpSaveDoc` | - |

### `sp_save_load`

```sph
fn sp_save_load(doc: *SpSaveDoc, path: string): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `doc` | `*SpSaveDoc` | - |
| `path` | `string` | - |

**Returns:** `bool`

### `sp_ui_panel`

```sph
fn sp_ui_panel(): i32
```

**Returns:** `i32`

### `sp_ui_button`

```sph
fn sp_ui_button(): i32
```

**Returns:** `i32`

### `sp_ui_label`

```sph
fn sp_ui_label(): i32
```

**Returns:** `i32`

### `sp_ui_textinput`

```sph
fn sp_ui_textinput(): i32
```

**Returns:** `i32`

### `sp_ui_image`

```sph
fn sp_ui_image(): i32
```

**Returns:** `i32`

### `sp_ui_progress`

```sph
fn sp_ui_progress(): i32
```

**Returns:** `i32`

### `sp_ui_slider`

```sph
fn sp_ui_slider(): i32
```

**Returns:** `i32`

### `sp_ui_checkbox`

```sph
fn sp_ui_checkbox(): i32
```

**Returns:** `i32`

### `sp_ui_dropdown`

```sph
fn sp_ui_dropdown(): i32
```

**Returns:** `i32`

### `sp_ui_scroll`

```sph
fn sp_ui_scroll(): i32
```

**Returns:** `i32`

### `sp_ui_tooltip`

```sph
fn sp_ui_tooltip(): i32
```

**Returns:** `i32`

### `sp_ui_hbox`

```sph
fn sp_ui_hbox(): i32
```

**Returns:** `i32`

### `sp_ui_vbox`

```sph
fn sp_ui_vbox(): i32
```

**Returns:** `i32`

### `sp_ui_grid`

```sph
fn sp_ui_grid(): i32
```

**Returns:** `i32`

### `sp_anchor_tl`

```sph
fn sp_anchor_tl(): i32
```

**Returns:** `i32`

### `sp_anchor_tc`

```sph
fn sp_anchor_tc(): i32
```

**Returns:** `i32`

### `sp_anchor_tr`

```sph
fn sp_anchor_tr(): i32
```

**Returns:** `i32`

### `sp_anchor_ml`

```sph
fn sp_anchor_ml(): i32
```

**Returns:** `i32`

### `sp_anchor_mc`

```sph
fn sp_anchor_mc(): i32
```

**Returns:** `i32`

### `sp_anchor_mr`

```sph
fn sp_anchor_mr(): i32
```

**Returns:** `i32`

### `sp_anchor_bl`

```sph
fn sp_anchor_bl(): i32
```

**Returns:** `i32`

### `sp_anchor_bc`

```sph
fn sp_anchor_bc(): i32
```

**Returns:** `i32`

### `sp_anchor_br`

```sph
fn sp_anchor_br(): i32
```

**Returns:** `i32`

### `sp_anchor_stretch`

```sph
fn sp_anchor_stretch(): i32
```

**Returns:** `i32`

### `sp_align_start`

```sph
fn sp_align_start(): i32
```

**Returns:** `i32`

### `sp_align_center`

```sph
fn sp_align_center(): i32
```

**Returns:** `i32`

### `sp_align_end`

```sph
fn sp_align_end(): i32
```

**Returns:** `i32`

### `sp_ui_fill_theme_dark`

```sph
fn sp_ui_fill_theme_dark(s: *SpUiStyle)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `s` | `*SpUiStyle` | - |

### `sp_ui_theme_dark`

```sph
fn sp_ui_theme_dark(): SpUiStyle
```

**Returns:** `SpUiStyle`

### `sp_ui_theme_light`

```sph
fn sp_ui_theme_light(): SpUiStyle
```

**Returns:** `SpUiStyle`

### `sp_ui_modulate_alpha`

```sph
fn sp_ui_modulate_alpha(argb: i32, alpha01: f32): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `argb` | `i32` | - |
| `alpha01` | `f32` | - |

**Returns:** `i32`

### `sp_ui_id_null`

```sph
fn sp_ui_id_null(): SpUiId
```

**Returns:** `SpUiId`

### `sp_ui_id_eq`

```sph
fn sp_ui_id_eq(a: SpUiId, b: SpUiId): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `a` | `SpUiId` | - |
| `b` | `SpUiId` | - |

**Returns:** `bool`

### `sp_ui_ctx_create`

```sph
fn sp_ui_ctx_create(capacity: i32, virt_w: f32, virt_h: f32): *SpUiContext
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `capacity` | `i32` | - |
| `virt_w` | `f32` | - |
| `virt_h` | `f32` | - |

**Returns:** `*SpUiContext`

### `sp_ui_root_id`

```sph
fn sp_ui_root_id(ctx: *SpUiContext): SpUiId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |

**Returns:** `SpUiId`

### `sp_ui_ctx_destroy`

```sph
fn sp_ui_ctx_destroy(ctx: *SpUiContext)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |

### `sp_ui_get_node`

```sph
fn sp_ui_get_node(ctx: *SpUiContext, id: SpUiId): *SpUiNode
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `id` | `SpUiId` | - |

**Returns:** `*SpUiNode`

### `sp_ui_create_widget`

```sph
fn sp_ui_create_widget(ctx: *SpUiContext, kind: i32, parent_id: SpUiId): SpUiId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `kind` | `i32` | - |
| `parent_id` | `SpUiId` | - |

**Returns:** `SpUiId`

### `sp_ui_set_text`

```sph
fn sp_ui_set_text(ctx: *SpUiContext, id: SpUiId, text: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `id` | `SpUiId` | - |
| `text` | `string` | - |

### `sp_ui_set_tooltip`

```sph
fn sp_ui_set_tooltip(ctx: *SpUiContext, id: SpUiId, text: string)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `id` | `SpUiId` | - |
| `text` | `string` | - |

### `sp_ui_set_screen_size`

```sph
fn sp_ui_set_screen_size(ctx: *SpUiContext, sw: f32, sh: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `sw` | `f32` | - |
| `sh` | `f32` | - |

### `sp_ui_layout_node`

```sph
fn sp_ui_layout_node(ctx: *SpUiContext, node_idx1: i32, depth: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `node_idx1` | `i32` | - |
| `depth` | `i32` | - |

### `sp_ui_layout_solve`

```sph
fn sp_ui_layout_solve(ctx: *SpUiContext)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |

### `sp_ui_emit_event`

```sph
fn sp_ui_emit_event(ctx: *SpUiContext, ev_id: i32, node_id: SpUiId, val_f: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `ev_id` | `i32` | - |
| `node_id` | `SpUiId` | - |
| `val_f` | `f32` | - |

### `sp_ui_point_in_node`

```sph
fn sp_ui_point_in_node(np: *SpUiNode, mx: f32, my: f32): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `np` | `*SpUiNode` | - |
| `mx` | `f32` | - |
| `my` | `f32` | - |

**Returns:** `bool`

### `sp_ui_hit_test`

```sph
fn sp_ui_hit_test(ctx: *SpUiContext, mx: f32, my: f32): SpUiId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `mx` | `f32` | - |
| `my` | `f32` | - |

**Returns:** `SpUiId`

### `sp_ui_process_mouse`

```sph
fn sp_ui_process_mouse(ctx: *SpUiContext, ms: *SpUiMouseState)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `ms` | `*SpUiMouseState` | - |

### `sp_ui_focus_next`

```sph
fn sp_ui_focus_next(ctx: *SpUiContext, dir: i32): SpUiId
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `dir` | `i32` | - |

**Returns:** `SpUiId`

### `sp_ui_text_insert_char`

```sph
fn sp_ui_text_insert_char(ctx: *SpUiContext, id: SpUiId, ascii_ch: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `id` | `SpUiId` | - |
| `ascii_ch` | `i32` | - |

### `sp_ui_text_backspace`

```sph
fn sp_ui_text_backspace(ctx: *SpUiContext, id: SpUiId)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `id` | `SpUiId` | - |

### `sp_ui_text_select_all`

```sph
fn sp_ui_text_select_all(ctx: *SpUiContext, id: SpUiId)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `id` | `SpUiId` | - |

### `sp_ui_start_tween`

```sph
fn sp_ui_start_tween(ctx: *SpUiContext, id: SpUiId, ox: f32, oy: f32, dur: f32, ease_kind: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `id` | `SpUiId` | - |
| `ox` | `f32` | - |
| `oy` | `f32` | - |
| `dur` | `f32` | - |
| `ease_kind` | `i32` | - |

### `sp_ui_update_tweens`

```sph
fn sp_ui_update_tweens(ctx: *SpUiContext, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `dt` | `f32` | - |

### `sp_ui_draw_node`

```sph
fn sp_ui_draw_node(ctx: *SpUiContext, backend: SpRenderBackend)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `backend` | `SpRenderBackend` | - |

### `sp_ui_render`

```sph
fn sp_ui_render(ctx: *SpUiContext, backend: SpRenderBackend)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpUiContext` | - |
| `backend` | `SpRenderBackend` | - |

## Structs

### Struct `SpError`

```sph
struct SpError
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `code` | `i32` | - |
| `subsystem` | `string` | - |
| `message` | `string` | - |

### Struct `SpFmtBuf`

```sph
struct SpFmtBuf
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `ptr` | `*u8` | - |
| `len` | `i64` | - |
| `cap` | `i64` | - |

### Struct `SpLogger`

```sph
struct SpLogger
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `min_level` | `i32` | - |
| `console_enabled` | `bool` | - |
| `file_enabled` | `bool` | - |
| `file_path` | `string` | - |
| `start_ms` | `i64` | - |
| `fmt_buf` | `SpFmtBuf` | - |

### Struct `SpEngineConfig`

```sph
struct SpEngineConfig
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `app_title` | `string` | - |
| `window_width` | `i32` | - |
| `window_height` | `i32` | - |
| `render_width` | `i32` | - |
| `render_height` | `i32` | - |
| `fullscreen` | `bool` | - |
| `target_fps` | `i32` | - |
| `fixed_dt` | `f32` | - |
| `max_frame_dt` | `f32` | - |
| `vsync` | `bool` | - |
| `renderer` | `i32` | - |
| `audio_enabled` | `bool` | - |
| `audio_sample_rate` | `i32` | - |
| `master_volume` | `f32` | - |
| `gravity_x` | `f32` | - |
| `gravity_y` | `f32` | - |
| `physics_substeps` | `i32` | - |
| `asset_root` | `string` | - |
| `debug_mode` | `bool` | - |
| `perf_monitoring` | `bool` | - |
| `headless` | `bool` | - |
| `console_log` | `bool` | - |
| `file_log` | `bool` | - |
| `log_file_path` | `string` | - |
| `log_level` | `i32` | - |

### Struct `SpSimdCaps`

```sph
struct SpSimdCaps
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `has_sse` | `bool` | - |
| `has_sse2` | `bool` | - |
| `has_sse3` | `bool` | - |
| `has_sse41` | `bool` | - |
| `has_avx` | `bool` | - |

### Struct `SpVec2`

```sph
struct SpVec2
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |

### Struct `SpVec2i`

```sph
struct SpVec2i
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `i32` | - |
| `y` | `i32` | - |

### Struct `SpVec3`

```sph
struct SpVec3
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `z` | `f32` | - |

### Struct `SpRect`

```sph
struct SpRect
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |

### Struct `SpRecti`

```sph
struct SpRecti
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |

### Struct `SpBounds`

```sph
struct SpBounds
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `min_x` | `f32` | - |
| `min_y` | `f32` | - |
| `max_x` | `f32` | - |
| `max_y` | `f32` | - |

### Struct `SpCircle`

```sph
struct SpCircle
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `radius` | `f32` | - |

### Struct `SpSegment`

```sph
struct SpSegment
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `ax` | `f32` | - |
| `ay` | `f32` | - |
| `bx` | `f32` | - |
| `by` | `f32` | - |

### Struct `SpClock`

```sph
struct SpClock
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `freq` | `i64` | - |
| `start_ticks` | `i64` | - |
| `prev_ticks` | `i64` | - |
| `dt` | `f32` | - |
| `total_time` | `f32` | - |

### Struct `SpWindow`

```sph
struct SpWindow
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `title` | `string` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `is_open` | `bool` | - |
| `is_fullscreen` | `bool` | - |

### Struct `SpRawInput`

```sph
struct SpRawInput
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `k0` | `i64` | - |
| `k1` | `i64` | - |
| `k2` | `i64` | - |
| `k3` | `i64` | - |
| `pk0` | `i64` | - |
| `pk1` | `i64` | - |
| `pk2` | `i64` | - |
| `pk3` | `i64` | - |
| `mouse_client_x` | `i32` | - |
| `mouse_client_y` | `i32` | - |
| `mouse_x` | `i32` | - |
| `mouse_y` | `i32` | - |

### Struct `SpColor`

```sph
struct SpColor
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `r` | `i32` | - |
| `g` | `i32` | - |
| `b` | `i32` | - |
| `a` | `i32` | - |

### Struct `SpColorF`

```sph
struct SpColorF
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `r` | `f32` | - |
| `g` | `f32` | - |
| `b` | `f32` | - |
| `a` | `f32` | - |

### Struct `SpCanvas`

```sph
struct SpCanvas
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `handle` | `*void` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `pixels` | `*i32` | - |
| `is_valid` | `bool` | - |
| `owns_pixels` | `bool` | - |

### Struct `SpGLContext`

```sph
struct SpGLContext
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `hwnd` | `*void` | - |
| `context` | `*void` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `is_active` | `bool` | - |

### Struct `SpTexture`

```sph
struct SpTexture
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `id` | `i32` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `pixels` | `*i32` | - |

### Struct `SpAtlasRegion`

```sph
struct SpAtlasRegion
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `texture_id` | `i32` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |
| `pivot_x` | `f32` | - |
| `pivot_y` | `f32` | - |

### Struct `SpTextureEntry`

```sph
struct SpTextureEntry
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `id` | `i32` | - |
| `used` | `bool` | - |
| `owns_pixels` | `bool` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `filter` | `i32` | - |
| `wrap` | `i32` | - |
| `pixels` | `*i32` | - |
| `gl_pixels` | `*i32` | - |
| `gl_tex_id` | `i32` | - |
| `gl_dirty` | `bool` | - |
| `byte_size` | `i64` | - |

### Struct `SpTextureManager`

```sph
struct SpTextureManager
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `capacity` | `i32` | - |
| `count` | `i32` | - |
| `total_bytes` | `i64` | - |
| `next_id` | `i32` | - |
| `entries` | `*SpTextureEntry` | - |

### Struct `SpFrameStats`

```sph
struct SpFrameStats
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `fps` | `i32` | - |
| `frame_time_ms` | `f32` | - |
| `update_time_ms` | `f32` | - |
| `render_time_ms` | `f32` | - |
| `frame_count` | `i64` | - |
| `fps_accum` | `i32` | - |
| `fps_timer` | `f32` | - |
| `fixed_accum` | `f32` | - |

### Struct `SpEngineContext`

```sph
struct SpEngineContext
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `config` | `SpEngineConfig` | - |
| `logger` | `SpLogger` | - |
| `simd` | `SpSimdCaps` | - |
| `window` | `SpWindow` | - |
| `canvas` | `SpCanvas` | - |
| `gl` | `SpGLContext` | - |
| `tex_mgr` | `SpTextureManager` | - |
| `active_renderer` | `i32` | - |
| `clock` | `SpClock` | - |
| `input` | `SpRawInput` | - |
| `stats` | `SpFrameStats` | - |
| `hud_buf` | `SpFmtBuf` | - |
| `audio_active` | `bool` | - |
| `is_running` | `bool` | - |
| `is_initialized` | `bool` | - |
| `exit_code` | `i32` | - |

### Struct `SpFrameArena`

```sph
struct SpFrameArena
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `base` | `*void` | - |
| `cap` | `i64` | - |
| `offset` | `i64` | - |
| `peak` | `i64` | - |
| `alloc_calls` | `i32` | - |

### Struct `SpBlockPool`

```sph
struct SpBlockPool
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `mem` | `*void` | - |
| `next_free` | `*i32` | - |
| `block_size` | `i64` | - |
| `cap` | `i32` | - |
| `free_head` | `i32` | - |
| `used_count` | `i32` | - |

### Struct `SpJobSlot`

```sph
struct SpJobSlot
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `i32` | - |
| `done` | `i32` | - |
| `arg` | `i32` | - |
| `dep_idx` | `i32` | - |

### Struct `SpJobSystem`

```sph
struct SpJobSystem
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cap` | `i32` | - |
| `count` | `i32` | - |
| `completed` | `i32` | - |
| `slots` | `*SpJobSlot` | - |

### Struct `SpProfZone`

```sph
struct SpProfZone
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `i32` | - |
| `start_ticks` | `i64` | - |
| `last_us` | `f32` | - |
| `total_us` | `f32` | - |
| `calls` | `i32` | - |

### Struct `SpProfiler`

```sph
struct SpProfiler
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `freq` | `i64` | - |
| `frame_start_ticks` | `i64` | - |
| `history` | `*f32` | - |
| `hist_head` | `i32` | - |
| `hist_count` | `i32` | - |
| `zones` | `*SpProfZone` | - |
| `draw_calls` | `i32` | - |
| `entity_count` | `i32` | - |
| `job_count` | `i32` | - |
| `heap_bytes` | `i64` | - |

### Struct `SpMat3`

```sph
struct SpMat3
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `m00` | `f32` | - |
| `m01` | `f32` | - |
| `m02` | `f32` | - |
| `m10` | `f32` | - |
| `m11` | `f32` | - |
| `m12` | `f32` | - |
| `m20` | `f32` | - |
| `m21` | `f32` | - |
| `m22` | `f32` | - |

### Struct `SpTransform2D`

```sph
struct SpTransform2D
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `position` | `SpVec2` | - |
| `rotation` | `f32` | - |
| `scale` | `SpVec2` | - |

### Struct `SpCamera2D`

```sph
struct SpCamera2D
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `rotation` | `f32` | - |
| `zoom` | `f32` | - |
| `viewport_x` | `i32` | - |
| `viewport_y` | `i32` | - |
| `viewport_w` | `i32` | - |
| `viewport_h` | `i32` | - |
| `has_bounds` | `bool` | - |
| `bounds_min_x` | `f32` | - |
| `bounds_min_y` | `f32` | - |
| `bounds_max_x` | `f32` | - |
| `bounds_max_y` | `f32` | - |
| `trauma` | `f32` | - |
| `shake_decay` | `f32` | - |
| `max_shake_offset` | `f32` | - |
| `max_shake_angle` | `f32` | - |
| `shake_offset_x` | `f32` | - |
| `shake_offset_y` | `f32` | - |
| `shake_angle` | `f32` | - |
| `shake_seed` | `i32` | - |

### Struct `SpGlCallArgs`

```sph
struct SpGlCallArgs
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `fn_ptr` | `*void` | - |
| `a0` | `i64` | - |
| `a1` | `i64` | - |
| `a2` | `i64` | - |
| `a3` | `i64` | - |
| `ret` | `i64` | - |

### Struct `SpGlExt`

```sph
struct SpGlExt
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `supported` | `bool` | - |
| `stub_mem` | `*void` | - |
| `stub_vtable` | `*void` | - |
| `p_create_shader` | `*void` | - |
| `p_shader_source` | `*void` | - |
| `p_compile_shader` | `*void` | - |
| `p_get_shaderiv` | `*void` | - |
| `p_get_shader_log` | `*void` | - |
| `p_delete_shader` | `*void` | - |
| `p_create_program` | `*void` | - |
| `p_attach_shader` | `*void` | - |
| `p_link_program` | `*void` | - |
| `p_get_programiv` | `*void` | - |
| `p_get_program_log` | `*void` | - |
| `p_use_program` | `*void` | - |
| `p_delete_program` | `*void` | - |
| `p_get_uniform_loc` | `*void` | - |
| `p_uniform_1i` | `*void` | - |
| `p_uniform_1f` | `*void` | - |

### Struct `SpShaderEntry`

```sph
struct SpShaderEntry
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `id` | `i32` | - |
| `used` | `bool` | - |
| `name` | `string` | - |
| `program_id` | `i32` | - |
| `valid` | `bool` | - |

### Struct `SpShaderManager`

```sph
struct SpShaderManager
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `ext` | `SpGlExt` | - |
| `capacity` | `i32` | - |
| `count` | `i32` | - |
| `next_id` | `i32` | - |
| `entries` | `*SpShaderEntry` | - |
| `last_log` | `SpFmtBuf` | - |

### Struct `SpRenderStats`

```sph
struct SpRenderStats
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `draw_calls` | `i32` | - |
| `batch_flushes` | `i32` | - |
| `sprites_submitted` | `i32` | - |
| `quads_submitted` | `i32` | - |
| `lines_submitted` | `i32` | - |
| `circles_submitted` | `i32` | - |
| `culled_sprites` | `i32` | - |
| `active_backend` | `i32` | - |

### Struct `SpRenderQuadCmd`

```sph
struct SpRenderQuadCmd
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |
| `color` | `i32` | - |
| `rotation` | `f32` | - |
| `pivot_x` | `f32` | - |
| `pivot_y` | `f32` | - |
| `blend_mode` | `i32` | - |
| `filled` | `bool` | - |
| `screen_space` | `bool` | - |

### Struct `SpRenderTexQuadCmd`

```sph
struct SpRenderTexQuadCmd
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `texture_id` | `i32` | - |
| `src_x` | `i32` | - |
| `src_y` | `i32` | - |
| `src_w` | `i32` | - |
| `src_h` | `i32` | - |
| `dst_x` | `f32` | - |
| `dst_y` | `f32` | - |
| `dst_w` | `f32` | - |
| `dst_h` | `f32` | - |
| `pivot_x` | `f32` | - |
| `pivot_y` | `f32` | - |
| `rotation` | `f32` | - |
| `color` | `i32` | - |
| `opacity` | `f32` | - |
| `flip_x` | `bool` | - |
| `flip_y` | `bool` | - |
| `blend_mode` | `i32` | - |
| `screen_space` | `bool` | - |

### Struct `SpRenderLineCmd`

```sph
struct SpRenderLineCmd
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x0` | `f32` | - |
| `y0` | `f32` | - |
| `x1` | `f32` | - |
| `y1` | `f32` | - |
| `thickness` | `f32` | - |
| `color` | `i32` | - |
| `screen_space` | `bool` | - |

### Struct `SpRenderCircleCmd`

```sph
struct SpRenderCircleCmd
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cx` | `f32` | - |
| `cy` | `f32` | - |
| `radius` | `f32` | - |
| `color` | `i32` | - |
| `filled` | `bool` | - |
| `segments` | `i32` | - |
| `screen_space` | `bool` | - |

### Struct `SpRenderTextCmd`

```sph
struct SpRenderTextCmd
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `text` | `string` | - |
| `color` | `i32` | - |
| `scale` | `i32` | - |
| `screen_space` | `bool` | - |

### Struct `SpSprite`

```sph
struct SpSprite
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `texture_id` | `i32` | - |
| `src_x` | `i32` | - |
| `src_y` | `i32` | - |
| `src_w` | `i32` | - |
| `src_h` | `i32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |
| `pivot_x` | `f32` | - |
| `pivot_y` | `f32` | - |
| `rotation` | `f32` | - |
| `color` | `i32` | - |
| `opacity` | `f32` | - |
| `flip_x` | `bool` | - |
| `flip_y` | `bool` | - |
| `layer` | `i32` | - |
| `sort_order` | `i32` | - |
| `blend_mode` | `i32` | - |

### Struct `SpSpriteBatch`

```sph
struct SpSpriteBatch
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `commands` | `*SpSprite` | - |
| `indices` | `*i32` | - |
| `count` | `i32` | - |
| `capacity` | `i32` | - |
| `max_batch_size` | `i32` | - |
| `culled_count` | `i32` | - |
| `batch_flushes` | `i32` | - |
| `draw_calls` | `i32` | - |

### Struct `SpCanvasBackendState`

```sph
struct SpCanvasBackendState
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `canvas` | `*SpCanvas` | - |
| `tex_mgr` | `*SpTextureManager` | - |
| `cam` | `*SpCamera2D` | - |
| `vp_x` | `i32` | - |
| `vp_y` | `i32` | - |
| `vp_w` | `i32` | - |
| `vp_h` | `i32` | - |
| `draw_calls` | `i32` | - |
| `batch_flushes` | `i32` | - |
| `sprites_submitted` | `i32` | - |
| `quads_submitted` | `i32` | - |
| `lines_submitted` | `i32` | - |
| `circles_submitted` | `i32` | - |
| `culled_sprites` | `i32` | - |
| `last_tex_id` | `i32` | - |
| `last_blend` | `i32` | - |
| `batch_open` | `bool` | - |

### Struct `SpGLBackendState`

```sph
struct SpGLBackendState
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `gl` | `*SpGLContext` | - |
| `tex_mgr` | `*SpTextureManager` | - |
| `cam` | `*SpCamera2D` | - |
| `vp_x` | `i32` | - |
| `vp_y` | `i32` | - |
| `vp_w` | `i32` | - |
| `vp_h` | `i32` | - |
| `draw_calls` | `i32` | - |
| `batch_flushes` | `i32` | - |
| `sprites_submitted` | `i32` | - |
| `quads_submitted` | `i32` | - |
| `lines_submitted` | `i32` | - |
| `circles_submitted` | `i32` | - |
| `culled_sprites` | `i32` | - |
| `batch_cap_quads` | `i32` | - |
| `quad_count` | `i32` | - |
| `positions` | `*f32` | - |
| `uvs` | `*f32` | - |
| `colors` | `*i32` | - |
| `active_tex_id` | `i32` | - |
| `active_gl_tex` | `i32` | - |
| `active_blend` | `i32` | - |
| `textured_mode` | `bool` | - |
| `font_tex_id` | `i32` | - |

### Struct `SpTileGrid`

```sph
struct SpTileGrid
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cols` | `i32` | - |
| `rows` | `i32` | - |
| `tile_size` | `i32` | - |
| `tiles` | `*i32` | - |

### Struct `SpLight2D`

```sph
struct SpLight2D
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `radius` | `f32` | - |
| `r` | `f32` | - |
| `g` | `f32` | - |
| `b` | `f32` | - |
| `intensity` | `f32` | - |

### Struct `SpLightmap`

```sph
struct SpLightmap
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `total_pixels` | `i32` | - |
| `r_buf` | `*f32` | - |
| `g_buf` | `*f32` | - |
| `b_buf` | `*f32` | - |

### Struct `SpLight2DEx`

```sph
struct SpLight2DEx
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `kind` | `i32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `dir_x` | `f32` | - |
| `dir_y` | `f32` | - |
| `radius` | `f32` | - |
| `r` | `f32` | - |
| `g` | `f32` | - |
| `b` | `f32` | - |
| `intensity` | `f32` | - |
| `attenuation_kind` | `i32` | - |
| `layer_mask` | `i32` | - |
| `cast_shadows` | `bool` | - |

### Struct `SpLightRay`

```sph
struct SpLightRay
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `lx` | `f32` | - |
| `ly` | `f32` | - |
| `px` | `f32` | - |
| `py` | `f32` | - |

### Struct `SpOcclusionGrid`

```sph
struct SpOcclusionGrid
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `grid` | `*SpTileGrid` | - |
| `solid_min` | `i32` | - |
| `solid_max` | `i32` | - |
| `layer_mask` | `i32` | - |

### Struct `SpNormalSurface`

```sph
struct SpNormalSurface
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `tex` | `*SpTexture` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |

### Struct `SpAABB`

```sph
struct SpAABB
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `min_x` | `f32` | - |
| `min_y` | `f32` | - |
| `max_x` | `f32` | - |
| `max_y` | `f32` | - |

### Struct `SpCollisionResult`

```sph
struct SpCollisionResult
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `resolved_x` | `f32` | - |
| `resolved_y` | `f32` | - |
| `hit_left` | `bool` | - |
| `hit_right` | `bool` | - |
| `hit_top` | `bool` | - |
| `hit_bottom` | `bool` | - |

### Struct `SpSpatialGrid`

```sph
struct SpSpatialGrid
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cell_size` | `i32` | - |
| `cols` | `i32` | - |
| `rows` | `i32` | - |
| `total_cells` | `i32` | - |
| `counts_buf` | `*i32` | - |
| `entries_buf` | `*i32` | - |
| `max_per_cell` | `i32` | - |

### Struct `SpPhysicsBody`

```sph
struct SpPhysicsBody
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `pos_x` | `f32` | - |
| `pos_y` | `f32` | - |
| `vel_x` | `f32` | - |
| `vel_y` | `f32` | - |
| `width` | `f32` | - |
| `height` | `f32` | - |
| `is_grounded` | `bool` | - |
| `was_grounded` | `bool` | - |
| `gravity_scale` | `f32` | - |
| `drag` | `f32` | - |

### Struct `SpShape2D`

```sph
struct SpShape2D
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `kind` | `i32` | - |
| `offset_x` | `f32` | - |
| `offset_y` | `f32` | - |
| `half_w` | `f32` | - |
| `half_h` | `f32` | - |
| `radius` | `f32` | - |
| `cap_half_len` | `f32` | - |
| `vert_count` | `i32` | - |
| `vx0` | `f32` | - |
| `vx1` | `f32` | - |
| `vx2` | `f32` | - |
| `vx3` | `f32` | - |
| `vx4` | `f32` | - |
| `vx5` | `f32` | - |
| `vx6` | `f32` | - |
| `vx7` | `f32` | - |
| `vy0` | `f32` | - |
| `vy1` | `f32` | - |
| `vy2` | `f32` | - |
| `vy3` | `f32` | - |
| `vy4` | `f32` | - |
| `vy5` | `f32` | - |
| `vy6` | `f32` | - |
| `vy7` | `f32` | - |

### Struct `SpPose2D`

```sph
struct SpPose2D
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `rot` | `f32` | - |

### Struct `SpSpatialHash`

```sph
struct SpSpatialHash
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cell_size` | `f32` | - |
| `inv_cell_size` | `f32` | - |
| `bucket_count` | `i32` | - |
| `bucket_mask` | `i32` | - |
| `head` | `*i32` | - |
| `node_body` | `*i32` | - |
| `node_next` | `*i32` | - |
| `node_count` | `i32` | - |
| `node_cap` | `i32` | - |
| `query_stamp` | `*i32` | - |
| `cur_stamp` | `i32` | - |
| `body_cap` | `i32` | - |

### Struct `SpHashQueryOut`

```sph
struct SpHashQueryOut
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `ids` | `*i32` | - |
| `max_out` | `i32` | - |

### Struct `SpContactManifold`

```sph
struct SpContactManifold
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `hit` | `bool` | - |
| `normal_x` | `f32` | - |
| `normal_y` | `f32` | - |
| `penetration` | `f32` | - |
| `contact_x` | `f32` | - |
| `contact_y` | `f32` | - |

### Struct `SpBodyShapePair`

```sph
struct SpBodyShapePair
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `shape` | `*SpShape2D` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `rot` | `f32` | - |

### Struct `SpWorldPoly`

```sph
struct SpWorldPoly
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `count` | `i32` | - |
| `vx0` | `f32` | - |
| `vx1` | `f32` | - |
| `vx2` | `f32` | - |
| `vx3` | `f32` | - |
| `vx4` | `f32` | - |
| `vx5` | `f32` | - |
| `vx6` | `f32` | - |
| `vx7` | `f32` | - |
| `vy0` | `f32` | - |
| `vy1` | `f32` | - |
| `vy2` | `f32` | - |
| `vy3` | `f32` | - |
| `vy4` | `f32` | - |
| `vy5` | `f32` | - |
| `vy6` | `f32` | - |
| `vy7` | `f32` | - |
| `cx` | `f32` | - |
| `cy` | `f32` | - |

### Struct `SpEntityId`

```sph
struct SpEntityId
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `index` | `i32` | - |
| `generation` | `i32` | - |

### Struct `SpObjectTable`

```sph
struct SpObjectTable
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `capacity` | `i32` | - |
| `high_water` | `i32` | - |
| `live_count` | `i32` | - |
| `free_top` | `i32` | - |
| `free_list` | `*i32` | - |
| `generations` | `*i32` | - |
| `alive` | `*i32` | - |
| `active` | `*i32` | - |
| `visible` | `*i32` | - |
| `persistent` | `*i32` | - |
| `pending_destroy` | `*i32` | - |
| `tags` | `*i32` | - |
| `layers` | `*i32` | - |
| `names` | `*u8` | - |
| `parents` | `*i32` | - |
| `first_children` | `*i32` | - |
| `next_siblings` | `*i32` | - |
| `prev_siblings` | `*i32` | - |

### Struct `SpEvent`

```sph
struct SpEvent
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `type_id` | `i32` | - |
| `priority` | `i32` | - |
| `source_index` | `i32` | - |
| `source_gen` | `i32` | - |
| `target_index` | `i32` | - |
| `target_gen` | `i32` | - |
| `i_arg0` | `i32` | - |
| `i_arg1` | `i32` | - |
| `f_arg0` | `f32` | - |
| `f_arg1` | `f32` | - |
| `tag` | `string` | - |

### Struct `SpSubMeta`

```sph
struct SpSubMeta
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `sub_id` | `i32` | - |
| `type_id` | `i32` | - |
| `active` | `bool` | - |
| `pending_unsub` | `bool` | - |

### Struct `SpEventBus`

```sph
struct SpEventBus
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `queue` | `*SpEvent` | - |
| `queue_count` | `i32` | - |
| `queue_cap` | `i32` | - |
| `sub_meta` | `*SpSubMeta` | - |
| `listeners` | `*void` | - |
| `sub_cap` | `i32` | - |
| `next_sub_id` | `i32` | - |
| `dispatch_depth` | `i32` | - |

### Struct `SpBodyId`

```sph
struct SpBodyId
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `index` | `i32` | - |
| `generation` | `i32` | - |

### Struct `SpJointId`

```sph
struct SpJointId
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `index` | `i32` | - |
| `generation` | `i32` | - |

### Struct `SpRigidBodyDesc`

```sph
struct SpRigidBodyDesc
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `kind` | `i32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `rotation` | `f32` | - |
| `mass` | `f32` | - |
| `friction` | `f32` | - |
| `restitution` | `f32` | - |
| `gravity_scale` | `f32` | - |
| `linear_damping` | `f32` | - |
| `angular_damping` | `f32` | - |
| `layer` | `i32` | - |
| `mask_bits` | `i32` | - |
| `is_trigger` | `bool` | - |
| `fixed_rotation` | `bool` | - |

### Struct `SpRigidBody2D`

```sph
struct SpRigidBody2D
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `index` | `i32` | - |
| `generation` | `i32` | - |
| `used` | `bool` | - |
| `active` | `bool` | - |
| `entity_index` | `i32` | - |
| `entity_gen` | `i32` | - |
| `user_tag` | `i32` | - |
| `kind` | `i32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `rotation` | `f32` | - |
| `vel_x` | `f32` | - |
| `vel_y` | `f32` | - |
| `angular_vel` | `f32` | - |
| `force_x` | `f32` | - |
| `force_y` | `f32` | - |
| `torque` | `f32` | - |
| `mass` | `f32` | - |
| `inv_mass` | `f32` | - |
| `inertia` | `f32` | - |
| `inv_inertia` | `f32` | - |
| `linear_damping` | `f32` | - |
| `angular_damping` | `f32` | - |
| `friction` | `f32` | - |
| `restitution` | `f32` | - |
| `gravity_scale` | `f32` | - |
| `layer` | `i32` | - |
| `mask_bits` | `i32` | - |
| `is_trigger` | `bool` | - |
| `fixed_rotation` | `bool` | - |
| `shape` | `SpShape2D` | - |
| `aabb` | `SpAABB` | - |

### Struct `SpJointSlot`

```sph
struct SpJointSlot
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `index` | `i32` | - |
| `generation` | `i32` | - |
| `used` | `bool` | - |
| `kind` | `i32` | - |
| `body_a_idx` | `i32` | - |
| `body_a_gen` | `i32` | - |
| `body_b_idx` | `i32` | - |
| `body_b_gen` | `i32` | - |
| `local_ax` | `f32` | - |
| `local_ay` | `f32` | - |
| `local_bx` | `f32` | - |
| `local_by` | `f32` | - |
| `rest_length` | `f32` | - |
| `stiffness` | `f32` | - |
| `damping` | `f32` | - |
| `ref_angle` | `f32` | - |
| `collide_connected` | `bool` | - |

### Struct `SpContactPair`

```sph
struct SpContactPair
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `idx_a` | `i32` | - |
| `gen_a` | `i32` | - |
| `idx_b` | `i32` | - |
| `gen_b` | `i32` | - |
| `is_trigger` | `bool` | - |

### Struct `SpPhysicsWorld`

```sph
struct SpPhysicsWorld
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `gravity_x` | `f32` | - |
| `gravity_y` | `f32` | - |
| `fixed_dt` | `f32` | - |
| `accumulator` | `f32` | - |
| `max_substeps` | `i32` | - |
| `velocity_iters` | `i32` | - |
| `position_iters` | `i32` | - |
| `bodies` | `*SpRigidBody2D` | - |
| `body_cap` | `i32` | - |
| `body_count` | `i32` | - |
| `joints` | `*SpJointSlot` | - |
| `joint_cap` | `i32` | - |
| `joint_count` | `i32` | - |
| `layer_matrix` | `*i32` | - |
| `broadphase` | `*SpSpatialHash` | - |
| `query_buf` | `*i32` | - |
| `query_cap` | `i32` | - |
| `prev_pairs` | `*SpContactPair` | - |
| `prev_pair_count` | `i32` | - |
| `curr_pairs` | `*SpContactPair` | - |
| `curr_pair_count` | `i32` | - |
| `pair_cap` | `i32` | - |
| `event_bus` | `*SpEventBus` | - |

### Struct `SpJointDesc`

```sph
struct SpJointDesc
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `kind` | `i32` | - |
| `body_a` | `SpBodyId` | - |
| `body_b` | `SpBodyId` | - |
| `local_ax` | `f32` | - |
| `local_ay` | `f32` | - |
| `local_bx` | `f32` | - |
| `local_by` | `f32` | - |
| `rest_length` | `f32` | - |
| `stiffness` | `f32` | - |
| `damping` | `f32` | - |
| `ref_angle` | `f32` | - |
| `collide_connected` | `bool` | - |

### Struct `SpRayQuery`

```sph
struct SpRayQuery
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `ox` | `f32` | - |
| `oy` | `f32` | - |
| `dx` | `f32` | - |
| `dy` | `f32` | - |
| `max_dist` | `f32` | - |
| `layer_mask` | `i32` | - |
| `include_triggers` | `bool` | - |

### Struct `SpRaycastHit`

```sph
struct SpRaycastHit
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `hit` | `bool` | - |
| `body_index` | `i32` | - |
| `body_gen` | `i32` | - |
| `point_x` | `f32` | - |
| `point_y` | `f32` | - |
| `normal_x` | `f32` | - |
| `normal_y` | `f32` | - |
| `fraction` | `f32` | - |
| `distance` | `f32` | - |

### Struct `SpPointQuery`

```sph
struct SpPointQuery
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `layer_mask` | `i32` | - |
| `include_triggers` | `bool` | - |

### Struct `SpOverlapQuery`

```sph
struct SpOverlapQuery
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `shape` | `*SpShape2D` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `rot` | `f32` | - |
| `layer_mask` | `i32` | - |
| `include_triggers` | `bool` | - |

### Struct `SpQueryHitList`

```sph
struct SpQueryHitList
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `hits` | `*SpRaycastHit` | - |
| `max_hits` | `i32` | - |

### Struct `SpQueryBodyList`

```sph
struct SpQueryBodyList
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `ids` | `*SpBodyId` | - |
| `max_out` | `i32` | - |

### Struct `SpSweepResult`

```sph
struct SpSweepResult
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `hit` | `bool` | - |
| `toi` | `f32` | - |
| `normal_x` | `f32` | - |
| `normal_y` | `f32` | - |

### Struct `SpParticleConfig`

```sph
struct SpParticleConfig
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `gravity_x` | `f32` | - |
| `gravity_y` | `f32` | - |
| `drag` | `f32` | - |

### Struct `SpParticle`

```sph
struct SpParticle
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `pos_x` | `f32` | - |
| `pos_y` | `f32` | - |
| `vel_x` | `f32` | - |
| `vel_y` | `f32` | - |
| `life` | `f32` | - |
| `max_life` | `f32` | - |
| `color` | `i32` | - |
| `active` | `bool` | - |

### Struct `SpAnimClipDesc`

```sph
struct SpAnimClipDesc
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `clip_id` | `i32` | - |
| `frame_count` | `i32` | - |
| `frame_duration` | `f32` | - |
| `start_x` | `i32` | - |
| `start_y` | `i32` | - |
| `frame_w` | `i32` | - |
| `frame_h` | `i32` | - |
| `stride_x` | `i32` | - |
| `looping` | `bool` | - |

### Struct `SpAnimState`

```sph
struct SpAnimState
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `clip_id` | `i32` | - |
| `frame` | `i32` | - |
| `timer` | `f32` | - |
| `speed` | `f32` | - |
| `flip_x` | `bool` | - |
| `is_playing` | `bool` | - |

### Struct `SpAnimKeyFrame`

```sph
struct SpAnimKeyFrame
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `rect` | `SpRecti` | - |
| `duration` | `f32` | - |
| `event_id` | `i32` | - |

### Struct `SpAnimClipEx`

```sph
struct SpAnimClipEx
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `id` | `i32` | - |
| `used` | `bool` | - |
| `loop_mode` | `i32` | - |
| `sync_group` | `i32` | - |
| `frame_count` | `i32` | - |
| `frames` | `*SpAnimKeyFrame` | - |

### Struct `SpAnimStateNode`

```sph
struct SpAnimStateNode
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `id` | `i32` | - |
| `used` | `bool` | - |
| `clip_id` | `i32` | - |
| `speed_mult` | `f32` | - |
| `blend_duration` | `f32` | - |

### Struct `SpAnimTransition`

```sph
struct SpAnimTransition
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `from_state` | `i32` | - |
| `to_state` | `i32` | - |
| `param_idx` | `i32` | - |
| `op` | `i32` | - |
| `val_i` | `i32` | - |
| `val_f` | `f32` | - |
| `has_exit_time` | `bool` | - |
| `duration` | `f32` | - |

### Struct `SpAnimParamSlot`

```sph
struct SpAnimParamSlot
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `b_val` | `bool` | - |
| `i_val` | `i32` | - |
| `f_val` | `f32` | - |

### Struct `SpAnimController`

```sph
struct SpAnimController
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `clip_cap` | `i32` | - |
| `clips` | `*SpAnimClipEx` | - |
| `state_cap` | `i32` | - |
| `states` | `*SpAnimStateNode` | - |
| `trans_cap` | `i32` | - |
| `transitions` | `*SpAnimTransition` | - |
| `params` | `*SpAnimParamSlot` | - |
| `curr_state` | `i32` | - |
| `prev_state` | `i32` | - |
| `curr_frame` | `i32` | - |
| `frame_dir` | `i32` | - |
| `timer` | `f32` | - |
| `speed_scale` | `f32` | - |
| `is_playing` | `bool` | - |
| `finished` | `bool` | - |
| `crossfade_time` | `f32` | - |
| `crossfade_dur` | `f32` | - |
| `crossfade_weight` | `f32` | - |
| `owner_entity` | `SpEntityId` | - |
| `event_bus` | `*SpEventBus` | - |

### Struct `SpBone2D`

```sph
struct SpBone2D
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `parent_idx` | `i32` | - |
| `local_x` | `f32` | - |
| `local_y` | `f32` | - |
| `local_rot` | `f32` | - |
| `world_x` | `f32` | - |
| `world_y` | `f32` | - |
| `world_rot` | `f32` | - |
| `length` | `f32` | - |

### Struct `SpSkeleton2D`

```sph
struct SpSkeleton2D
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `bone_count` | `i32` | - |
| `bone_cap` | `i32` | - |
| `bones` | `*SpBone2D` | - |

### Struct `SpByteBuf`

```sph
struct SpByteBuf
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `data` | `*void` | - |
| `len` | `i64` | - |
| `cap` | `i64` | - |

### Struct `SpByteReader`

```sph
struct SpByteReader
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `data` | `*void` | - |
| `len` | `i64` | - |
| `pos` | `i64` | - |

### Struct `SpDecodedAudio`

```sph
struct SpDecodedAudio
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `valid` | `bool` | - |
| `sample_rate` | `i32` | - |
| `channels` | `i32` | - |
| `bits_per_sample` | `i32` | - |
| `frame_count` | `i32` | - |
| `samples` | `*void` | - |
| `byte_size` | `i64` | - |

### Struct `SpAudioVoice`

```sph
struct SpAudioVoice
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `active` | `bool` | - |
| `generation` | `i32` | - |
| `bus` | `i32` | - |
| `looping` | `bool` | - |
| `audio` | `*SpDecodedAudio` | - |
| `sample_pos` | `f32` | - |
| `volume` | `f32` | - |
| `pan` | `f32` | - |
| `pitch` | `f32` | - |
| `fade_gain` | `f32` | - |
| `fade_target` | `f32` | - |
| `fade_rate` | `f32` | - |
| `stop_on_fade_zero` | `bool` | - |
| `is_stream` | `bool` | - |
| `stream_fp` | `*void` | - |
| `stream_data_start` | `i64` | - |
| `stream_data_bytes` | `i64` | - |
| `stream_bytes_read` | `i64` | - |
| `stream_channels` | `i32` | - |
| `stream_rate` | `i32` | - |
| `stream_buf` | `*void` | - |
| `stream_buf_frames` | `i32` | - |
| `stream_buf_pos` | `f32` | - |

### Struct `SpAudioCmd`

```sph
struct SpAudioCmd
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `kind` | `i32` | - |
| `voice_idx` | `i32` | - |
| `bus` | `i32` | - |
| `looping` | `bool` | - |
| `f_val0` | `f32` | - |
| `f_val1` | `f32` | - |
| `ptr_val` | `*void` | - |

### Struct `SpAudioMixer`

```sph
struct SpAudioMixer
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `sample_rate` | `i32` | - |
| `max_voices` | `i32` | - |
| `voices` | `*SpAudioVoice` | - |
| `bus_vol` | `*f32` | - |
| `bus_mute` | `*i32` | - |
| `cmd_cap` | `i32` | - |
| `cmd_head` | `i32` | - |
| `cmd_tail` | `i32` | - |
| `cmds` | `*SpAudioCmd` | - |
| `listener_x` | `f32` | - |
| `listener_y` | `f32` | - |
| `max_hear_dist` | `f32` | - |
| `winmm_open` | `bool` | - |
| `hwo` | `*void` | - |
| `buf_count` | `i32` | - |
| `buf_frames` | `i32` | - |
| `hdrs` | `*void` | - |
| `pcm_bufs` | `*void` | - |
| `next_voice_gen` | `i32` | - |

### Struct `SpGamepadState`

```sph
struct SpGamepadState
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `connected` | `bool` | - |
| `buttons` | `i32` | - |
| `prev_buttons` | `i32` | - |
| `lx` | `f32` | - |
| `ly` | `f32` | - |
| `rx` | `f32` | - |
| `ry` | `f32` | - |
| `lt` | `f32` | - |
| `rt` | `f32` | - |
| `deadzone` | `f32` | - |

### Struct `SpInputBinding`

```sph
struct SpInputBinding
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `kind` | `i32` | - |
| `action_id` | `i32` | - |
| `code` | `i32` | - |
| `pad_idx` | `i32` | - |
| `scale` | `f32` | - |

### Struct `SpInputActionState`

```sph
struct SpInputActionState
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `id` | `i32` | - |
| `down` | `bool` | - |
| `prev_down` | `bool` | - |
| `axis` | `f32` | - |

### Struct `SpInputSystem`

```sph
struct SpInputSystem
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `raw` | `SpRawInput` | - |
| `pads` | `*SpGamepadState` | - |
| `action_cap` | `i32` | - |
| `actions` | `*SpInputActionState` | - |
| `bind_cap` | `i32` | - |
| `bindings` | `*SpInputBinding` | - |
| `mouse_wheel` | `i32` | - |
| `event_bus` | `*SpEventBus` | - |

### Struct `SpTransformComp`

```sph
struct SpTransformComp
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `local_x` | `f32` | - |
| `local_y` | `f32` | - |
| `local_rot` | `f32` | - |
| `local_sx` | `f32` | - |
| `local_sy` | `f32` | - |
| `world_x` | `f32` | - |
| `world_y` | `f32` | - |
| `world_rot` | `f32` | - |
| `world_sx` | `f32` | - |
| `world_sy` | `f32` | - |
| `m00` | `f32` | - |
| `m01` | `f32` | - |
| `m02` | `f32` | - |
| `m10` | `f32` | - |
| `m11` | `f32` | - |
| `m12` | `f32` | - |
| `m20` | `f32` | - |
| `m21` | `f32` | - |
| `m22` | `f32` | - |
| `dirty` | `bool` | - |
| `enabled` | `bool` | - |

### Struct `SpSpriteComp`

```sph
struct SpSpriteComp
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `texture_id` | `i32` | - |
| `src_x` | `i32` | - |
| `src_y` | `i32` | - |
| `src_w` | `i32` | - |
| `src_h` | `i32` | - |
| `color` | `i32` | - |
| `pivot_x` | `f32` | - |
| `pivot_y` | `f32` | - |
| `flip_x` | `bool` | - |
| `flip_y` | `bool` | - |
| `layer` | `i32` | - |
| `sort_order` | `i32` | - |
| `enabled` | `bool` | - |

### Struct `SpRigidBodyComp`

```sph
struct SpRigidBodyComp
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `body_kind` | `i32` | - |
| `vel_x` | `f32` | - |
| `vel_y` | `f32` | - |
| `force_x` | `f32` | - |
| `force_y` | `f32` | - |
| `mass` | `f32` | - |
| `inv_mass` | `f32` | - |
| `gravity_scale` | `f32` | - |
| `drag` | `f32` | - |
| `restitution` | `f32` | - |
| `friction` | `f32` | - |
| `grounded` | `bool` | - |
| `enabled` | `bool` | - |

### Struct `SpColliderComp`

```sph
struct SpColliderComp
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `shape_kind` | `i32` | - |
| `offset_x` | `f32` | - |
| `offset_y` | `f32` | - |
| `size_w` | `f32` | - |
| `size_h` | `f32` | - |
| `radius` | `f32` | - |
| `layer_mask` | `i32` | - |
| `collide_mask` | `i32` | - |
| `is_trigger` | `bool` | - |
| `enabled` | `bool` | - |

### Struct `SpAnimatorComp`

```sph
struct SpAnimatorComp
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `sheet_rows` | `i32` | - |
| `sheet_cols` | `i32` | - |
| `current_clip` | `i32` | - |
| `current_frame` | `i32` | - |
| `frame_count` | `i32` | - |
| `frame_duration` | `f32` | - |
| `timer` | `f32` | - |
| `looping` | `bool` | - |
| `playing` | `bool` | - |
| `finished` | `bool` | - |
| `enabled` | `bool` | - |

### Struct `SpAudioSourceComp`

```sph
struct SpAudioSourceComp
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `clip_id` | `i32` | - |
| `volume` | `f32` | - |
| `pitch` | `f32` | - |
| `looping` | `bool` | - |
| `playing` | `bool` | - |
| `spatial` | `bool` | - |
| `enabled` | `bool` | - |

### Struct `SpParticleEmitterComp`

```sph
struct SpParticleEmitterComp
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `rate` | `f32` | - |
| `timer` | `f32` | - |
| `life` | `f32` | - |
| `speed_min` | `f32` | - |
| `speed_max` | `f32` | - |
| `color` | `i32` | - |
| `burst_count` | `i32` | - |
| `enabled` | `bool` | - |

### Struct `SpCameraComp`

```sph
struct SpCameraComp
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `zoom` | `f32` | - |
| `vp_x` | `i32` | - |
| `vp_y` | `i32` | - |
| `vp_w` | `i32` | - |
| `vp_h` | `i32` | - |
| `bounds_min_x` | `f32` | - |
| `bounds_min_y` | `f32` | - |
| `bounds_max_x` | `f32` | - |
| `bounds_max_y` | `f32` | - |
| `follow_index` | `i32` | - |
| `follow_gen` | `i32` | - |
| `shake_trauma` | `f32` | - |
| `is_primary` | `bool` | - |
| `enabled` | `bool` | - |

### Struct `SpComponentPool`

```sph
struct SpComponentPool
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `registered` | `bool` | - |
| `comp_id` | `i32` | - |
| `elem_size` | `i32` | - |
| `max_entities` | `i32` | - |
| `count` | `i32` | - |
| `name` | `string` | - |
| `data` | `*u8` | - |
| `dense_entities` | `*i32` | - |
| `sparse` | `*i32` | - |
| `enabled_flags` | `*i32` | - |

### Struct `SpArchetypeBucket`

```sph
struct SpArchetypeBucket
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `signature` | `i64` | - |
| `count` | `i32` | - |
| `capacity` | `i32` | - |
| `entities` | `*i32` | - |

### Struct `SpEcsWorld`

```sph
struct SpEcsWorld
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `objects` | `*SpObjectTable` | - |
| `max_entities` | `i32` | - |
| `next_custom_comp_id` | `i32` | - |
| `pools` | `*SpComponentPool` | - |
| `signatures` | `*i64` | - |
| `archetypes` | `*SpArchetypeBucket` | - |
| `arch_count` | `i32` | - |
| `arch_cap` | `i32` | - |
| `entity_arch_idx` | `*i32` | - |
| `entity_arch_pos` | `*i32` | - |
| `lifecycle_handlers` | `*void` | - |
| `lifecycle_handler_count` | `i32` | - |

### Struct `SpSceneEnv`

```sph
struct SpSceneEnv
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `engine` | `*SpEngineContext` | - |
| `world` | `*SpEcsWorld` | - |
| `bus` | `*SpEventBus` | - |

### Struct `SpSceneMeta`

```sph
struct SpSceneMeta
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `loaded` | `bool` | - |
| `name` | `string` | - |

### Struct `SpSceneManager`

```sph
struct SpSceneManager
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `max_scenes` | `i32` | - |
| `scene_count` | `i32` | - |
| `meta` | `*SpSceneMeta` | - |
| `scenes` | `*void` | - |
| `stack` | `*i32` | - |
| `stack_count` | `i32` | - |
| `stack_cap` | `i32` | - |
| `deferred_slot` | `i32` | - |
| `deferred_duration` | `f32` | - |
| `trans_active` | `bool` | - |
| `trans_phase` | `i32` | - |
| `trans_timer` | `f32` | - |
| `trans_duration` | `f32` | - |
| `trans_alpha` | `f32` | - |
| `trans_target_slot` | `i32` | - |

### Struct `SpDecodedImage`

```sph
struct SpDecodedImage
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `valid` | `bool` | - |
| `width` | `i32` | - |
| `height` | `i32` | - |
| `pixels` | `*i32` | - |
| `byte_size` | `i64` | - |

### Struct `SpBitReader`

```sph
struct SpBitReader
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `data` | `*void` | - |
| `len` | `i64` | - |
| `byte_pos` | `i64` | - |
| `bit_buf` | `i64` | - |
| `bit_cnt` | `i32` | - |

### Struct `SpHuffTree`

```sph
struct SpHuffTree
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `counts` | `*i32` | - |
| `symbols` | `*i32` | - |
| `max_syms` | `i32` | - |

### Struct `SpGlyphMetric`

```sph
struct SpGlyphMetric
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `id` | `i32` | - |
| `x` | `i32` | - |
| `y` | `i32` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |
| `xoff` | `i32` | - |
| `yoff` | `i32` | - |
| `xadv` | `i32` | - |

### Struct `SpBitmapFont`

```sph
struct SpBitmapFont
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `valid` | `bool` | - |
| `texture_id` | `i32` | - |
| `line_height` | `i32` | - |
| `base_y` | `i32` | - |
| `cell_w` | `i32` | - |
| `cell_h` | `i32` | - |
| `first_char` | `i32` | - |
| `cols` | `i32` | - |
| `glyph_count` | `i32` | - |
| `glyph_cap` | `i32` | - |
| `glyphs` | `*SpGlyphMetric` | - |

### Struct `SpSpriteSheetAsset`

```sph
struct SpSpriteSheetAsset
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `valid` | `bool` | - |
| `texture_id` | `i32` | - |
| `region_count` | `i32` | - |
| `region_cap` | `i32` | - |
| `regions` | `*SpAtlasRegion` | - |

### Struct `SpAnimDefAsset`

```sph
struct SpAnimDefAsset
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `valid` | `bool` | - |
| `fps` | `f32` | - |
| `loop_flag` | `bool` | - |
| `frame_count` | `i32` | - |
| `frames` | `*i32` | - |

### Struct `SpShaderSourceAsset`

```sph
struct SpShaderSourceAsset
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `valid` | `bool` | - |
| `buf` | `SpByteBuf` | - |

### Struct `SpAssetHandle`

```sph
struct SpAssetHandle
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `id` | `i32` | - |
| `generation` | `i32` | - |
| `kind` | `i32` | - |

### Struct `SpAssetDepEdge`

```sph
struct SpAssetDepEdge
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `parent_id` | `i32` | - |
| `child_id` | `i32` | - |
| `child_gen` | `i32` | - |
| `used` | `bool` | - |

### Struct `SpAssetDeferredFree`

```sph
struct SpAssetDeferredFree
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `kind` | `i32` | - |
| `ptr` | `*void` | - |

### Struct `SpAssetSlot`

```sph
struct SpAssetSlot
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `is_placeholder` | `bool` | - |
| `id` | `i32` | - |
| `generation` | `i32` | - |
| `kind` | `i32` | - |
| `ref_count` | `i32` | - |
| `byte_size` | `i64` | - |
| `last_mtime` | `i64` | - |
| `reload_count` | `i32` | - |
| `path_hash` | `i64` | - |
| `path_len` | `i32` | - |
| `path_bytes` | `*void` | - |
| `payload` | `*void` | - |
| `tex_id` | `i32` | - |

### Struct `SpAssetManager`

```sph
struct SpAssetManager
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `capacity` | `i32` | - |
| `count` | `i32` | - |
| `total_bytes` | `i64` | - |
| `budget_bytes` | `i64` | - |
| `slots` | `*SpAssetSlot` | - |
| `dep_cap` | `i32` | - |
| `deps` | `*SpAssetDepEdge` | - |
| `deferred_cap` | `i32` | - |
| `deferred_count` | `i32` | - |
| `deferred` | `*SpAssetDeferredFree` | - |
| `hot_reload_enabled` | `bool` | - |
| `poll_interval_frames` | `i32` | - |
| `frame_counter` | `i32` | - |
| `placeholder_img` | `SpDecodedImage` | - |

### Struct `SpParticlePool`

```sph
struct SpParticlePool
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `capacity` | `i32` | - |
| `active_count` | `i32` | - |
| `px` | `*f32` | - |
| `py` | `*f32` | - |
| `vx` | `*f32` | - |
| `vy` | `*f32` | - |
| `rot` | `*f32` | - |
| `vrot` | `*f32` | - |
| `life` | `*f32` | - |
| `max_life` | `*f32` | - |
| `size_start` | `*f32` | - |
| `size_end` | `*f32` | - |
| `col_start` | `*i32` | - |
| `col_end` | `*i32` | - |
| `active` | `*i32` | - |

### Struct `SpParticleEmitter`

```sph
struct SpParticleEmitter
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `gravity_x` | `f32` | - |
| `gravity_y` | `f32` | - |
| `drag` | `f32` | - |
| `angle_rad` | `f32` | - |
| `spread_rad` | `f32` | - |
| `speed_min` | `f32` | - |
| `speed_max` | `f32` | - |
| `life_min` | `f32` | - |
| `life_max` | `f32` | - |
| `size_start` | `f32` | - |
| `size_end` | `f32` | - |
| `col_start` | `i32` | - |
| `col_end` | `i32` | - |
| `rate` | `f32` | - |
| `accum` | `f32` | - |
| `emitting` | `bool` | - |
| `texture_id` | `i32` | - |
| `src_rect` | `SpRecti` | - |
| `layer` | `i32` | - |
| `rng_state` | `i32` | - |

### Struct `SpTileChunk`

```sph
struct SpTileChunk
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `dirty` | `bool` | - |
| `non_empty` | `i32` | - |

### Struct `SpAnimTileDef`

```sph
struct SpAnimTileDef
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `base_tile` | `i32` | - |
| `frame_count` | `i32` | - |
| `frame_duration` | `f32` | - |

### Struct `SpTilemap`

```sph
struct SpTilemap
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cols` | `i32` | - |
| `rows` | `i32` | - |
| `tile_w` | `i32` | - |
| `tile_h` | `i32` | - |
| `texture_id` | `i32` | - |
| `tileset_cols` | `i32` | - |
| `chunk_cols` | `i32` | - |
| `chunk_rows` | `i32` | - |
| `chunks` | `*SpTileChunk` | - |
| `tiles` | `*i32` | - |
| `anim_count` | `i32` | - |
| `anim_defs` | `*SpAnimTileDef` | - |
| `anim_time` | `f32` | - |

### Struct `SpPrefabChildRef`

```sph
struct SpPrefabChildRef
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `child_prefab_id` | `i32` | - |
| `offset_x` | `f32` | - |
| `offset_y` | `f32` | - |

### Struct `SpPrefabDef`

```sph
struct SpPrefabDef
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `id` | `i32` | - |
| `tag` | `i32` | - |
| `layer` | `i32` | - |
| `has_transform` | `bool` | - |
| `local_x` | `f32` | - |
| `local_y` | `f32` | - |
| `local_rot` | `f32` | - |
| `local_sx` | `f32` | - |
| `local_sy` | `f32` | - |
| `has_sprite` | `bool` | - |
| `tex_id` | `i32` | - |
| `src_w` | `i32` | - |
| `src_h` | `i32` | - |
| `color` | `i32` | - |
| `has_rigidbody` | `bool` | - |
| `rb_kind` | `i32` | - |
| `mass` | `f32` | - |
| `child_count` | `i32` | - |
| `children` | `*SpPrefabChildRef` | - |

### Struct `SpPrefabOverride`

```sph
struct SpPrefabOverride
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `override_pos` | `bool` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `override_color` | `bool` | - |
| `color` | `i32` | - |
| `override_tag` | `bool` | - |
| `tag` | `i32` | - |

### Struct `SpPrefabRegistry`

```sph
struct SpPrefabRegistry
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cap` | `i32` | - |
| `defs` | `*SpPrefabDef` | - |

### Struct `SpPrefabInstArgs`

```sph
struct SpPrefabInstArgs
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `reg` | `*SpPrefabRegistry` | - |
| `ecs` | `*SpEcsWorld` | - |
| `ov` | `*SpPrefabOverride` | - |

### Struct `SpAiFsm`

```sph
struct SpAiFsm
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `state` | `i32` | - |
| `prev_state` | `i32` | - |
| `state_time` | `f32` | - |

### Struct `SpBtNode`

```sph
struct SpBtNode
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `kind` | `i32` | - |
| `leaf_id` | `i32` | - |
| `first_child` | `i32` | - |
| `next_sibling` | `i32` | - |

### Struct `SpBehaviorTree`

```sph
struct SpBehaviorTree
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cap` | `i32` | - |
| `count` | `i32` | - |
| `nodes` | `*SpBtNode` | - |

### Struct `SpNavGrid`

```sph
struct SpNavGrid
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cols` | `i32` | - |
| `rows` | `i32` | - |
| `cell_size` | `f32` | - |
| `costs` | `*i32` | - |
| `g_score` | `*i32` | - |
| `came_from` | `*i32` | - |
| `closed` | `*i32` | - |
| `heap_idx` | `*i32` | - |
| `heap_f` | `*i32` | - |

### Struct `SpNavPath`

```sph
struct SpNavPath
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `count` | `i32` | - |
| `cap` | `i32` | - |
| `points` | `*SpVec2` | - |

### Struct `SpNavQuery`

```sph
struct SpNavQuery
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `sc` | `i32` | - |
| `sr` | `i32` | - |
| `gc` | `i32` | - |
| `gr` | `i32` | - |

### Struct `SpSaveEntry`

```sph
struct SpSaveEntry
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `key_hash` | `i64` | - |
| `kind` | `i32` | - |
| `i_val` | `i32` | - |
| `f_val` | `f32` | - |

### Struct `SpSaveDoc`

```sph
struct SpSaveDoc
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `version` | `i32` | - |
| `migrated_from` | `i32` | - |
| `cap` | `i32` | - |
| `count` | `i32` | - |
| `entries` | `*SpSaveEntry` | - |

### Struct `SpUiStyle`

```sph
struct SpUiStyle
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `bg_color` | `i32` | - |
| `hover_color` | `i32` | - |
| `press_color` | `i32` | - |
| `disabled_color` | `i32` | - |
| `accent_color` | `i32` | - |
| `border_color` | `i32` | - |
| `focus_color` | `i32` | - |
| `text_color` | `i32` | - |
| `tooltip_bg` | `i32` | - |
| `font_scale` | `i32` | - |

### Struct `SpUiId`

```sph
struct SpUiId
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `index` | `i32` | - |
| `generation` | `i32` | - |

### Struct `SpUiNode`

```sph
struct SpUiNode
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `used` | `bool` | - |
| `index` | `i32` | - |
| `generation` | `i32` | - |
| `kind` | `i32` | - |
| `parent` | `i32` | - |
| `first_child` | `i32` | - |
| `next_sibling` | `i32` | - |
| `prev_sibling` | `i32` | - |
| `anchor` | `i32` | - |
| `align_x` | `i32` | - |
| `align_y` | `i32` | - |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `w` | `f32` | - |
| `h` | `f32` | - |
| `margin_l` | `f32` | - |
| `margin_r` | `f32` | - |
| `margin_t` | `f32` | - |
| `margin_b` | `f32` | - |
| `pad_l` | `f32` | - |
| `pad_r` | `f32` | - |
| `pad_t` | `f32` | - |
| `pad_b` | `f32` | - |
| `spacing` | `f32` | - |
| `grid_cols` | `i32` | - |
| `z_order` | `i32` | - |
| `clip_children` | `bool` | - |
| `calc_x` | `f32` | - |
| `calc_y` | `f32` | - |
| `calc_w` | `f32` | - |
| `calc_h` | `f32` | - |
| `scroll_x` | `f32` | - |
| `scroll_y` | `f32` | - |
| `content_h` | `f32` | - |
| `visible` | `bool` | - |
| `enabled` | `bool` | - |
| `focusable` | `bool` | - |
| `hovered` | `bool` | - |
| `pressed` | `bool` | - |
| `focused` | `bool` | - |
| `checked` | `bool` | - |
| `expanded` | `bool` | - |
| `handled_click` | `bool` | - |
| `value` | `f32` | - |
| `min_val` | `f32` | - |
| `max_val` | `f32` | - |
| `selected_idx` | `i32` | - |
| `option_count` | `i32` | - |
| `tex_id` | `i32` | - |
| `src_x` | `i32` | - |
| `src_y` | `i32` | - |
| `src_w` | `i32` | - |
| `src_h` | `i32` | - |
| `custom_bg` | `i32` | - |
| `text_buf` | `*void` | - |
| `text_len` | `i32` | - |
| `cursor_pos` | `i32` | - |
| `sel_start` | `i32` | - |
| `sel_end` | `i32` | - |
| `tooltip_buf` | `*void` | - |
| `tooltip_len` | `i32` | - |
| `tween_alpha` | `f32` | - |
| `tween_ox` | `f32` | - |
| `tween_oy` | `f32` | - |
| `tween_scale` | `f32` | - |
| `tween_timer` | `f32` | - |
| `tween_dur` | `f32` | - |
| `tween_ease` | `i32` | - |

### Struct `SpUiContext`

```sph
struct SpUiContext
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `cap` | `i32` | - |
| `count` | `i32` | - |
| `nodes` | `*SpUiNode` | - |
| `root_idx` | `i32` | - |
| `root_gen` | `i32` | - |
| `virtual_w` | `f32` | - |
| `virtual_h` | `f32` | - |
| `screen_w` | `f32` | - |
| `screen_h` | `f32` | - |
| `dpi_scale` | `f32` | - |
| `hovered_idx` | `i32` | - |
| `hovered_gen` | `i32` | - |
| `pressed_idx` | `i32` | - |
| `pressed_gen` | `i32` | - |
| `focused_idx` | `i32` | - |
| `focused_gen` | `i32` | - |
| `hover_time` | `f32` | - |
| `theme` | `*SpUiStyle` | - |
| `event_bus` | `*SpEventBus` | - |
| `render_node_idx1` | `i32` | - |

### Struct `SpUiMouseState`

```sph
struct SpUiMouseState
```

**Fields:**

| Field | Type | Description |
| :---- | :--- | :---------- |
| `x` | `f32` | - |
| `y` | `f32` | - |
| `down` | `bool` | - |
| `prev_down` | `bool` | - |
| `wheel_dy` | `f32` | - |
| `dt` | `f32` | - |

## Classes

### Class `SpCanvasBackend`

*Implements:* `SpRenderBackend`

**Properties:**

| Property | Type | Description |
| :------- | :--- | :---------- |
| `state` | `*SpCanvasBackendState` | - |

#### Methods

##### `init`

```sph
fn init(canvas: *SpCanvas, tex_mgr: *SpTextureManager, w: i32, h: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `canvas` | `*SpCanvas` | - |
| `tex_mgr` | `*SpTextureManager` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |

##### `destroy`

```sph
fn destroy()
```

##### `begin_frame`

```sph
fn begin_frame(clear_color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `clear_color` | `i32` | - |

##### `end_frame`

```sph
fn end_frame()
```

##### `set_viewport`

```sph
fn set_viewport(rect: *SpRecti)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rect` | `*SpRecti` | - |

##### `set_camera`

```sph
fn set_camera(cam: *SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `*SpCamera2D` | - |

##### `set_texture_manager`

```sph
fn set_texture_manager(mgr: *SpTextureManager)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |

##### `draw_quad`

```sph
fn draw_quad(cmd: *SpRenderQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderQuadCmd` | - |

##### `draw_textured_quad`

```sph
fn draw_textured_quad(cmd: *SpRenderTexQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderTexQuadCmd` | - |

##### `draw_line`

```sph
fn draw_line(cmd: *SpRenderLineCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderLineCmd` | - |

##### `draw_circle`

```sph
fn draw_circle(cmd: *SpRenderCircleCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderCircleCmd` | - |

##### `draw_text`

```sph
fn draw_text(cmd: *SpRenderTextCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderTextCmd` | - |

##### `flush_batches`

```sph
fn flush_batches()
```

##### `get_stats`

```sph
fn get_stats(out_stats: *SpRenderStats)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `out_stats` | `*SpRenderStats` | - |

### Class `SpGLBackend`

*Implements:* `SpRenderBackend`

**Properties:**

| Property | Type | Description |
| :------- | :--- | :---------- |
| `state` | `*SpGLBackendState` | - |

#### Methods

##### `init`

```sph
fn init(gl: *SpGLContext, tex_mgr: *SpTextureManager, w: i32, h: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `gl` | `*SpGLContext` | - |
| `tex_mgr` | `*SpTextureManager` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |

##### `destroy`

```sph
fn destroy()
```

##### `begin_frame`

```sph
fn begin_frame(clear_color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `clear_color` | `i32` | - |

##### `end_frame`

```sph
fn end_frame()
```

##### `set_viewport`

```sph
fn set_viewport(rect: *SpRecti)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rect` | `*SpRecti` | - |

##### `set_camera`

```sph
fn set_camera(cam: *SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `*SpCamera2D` | - |

##### `set_texture_manager`

```sph
fn set_texture_manager(mgr: *SpTextureManager)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |

##### `draw_quad`

```sph
fn draw_quad(cmd: *SpRenderQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderQuadCmd` | - |

##### `draw_textured_quad`

```sph
fn draw_textured_quad(cmd: *SpRenderTexQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderTexQuadCmd` | - |

##### `draw_line`

```sph
fn draw_line(cmd: *SpRenderLineCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderLineCmd` | - |

##### `draw_circle`

```sph
fn draw_circle(cmd: *SpRenderCircleCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderCircleCmd` | - |

##### `draw_text`

```sph
fn draw_text(cmd: *SpRenderTextCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderTextCmd` | - |

##### `flush_batches`

```sph
fn flush_batches()
```

##### `get_stats`

```sph
fn get_stats(out_stats: *SpRenderStats)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `out_stats` | `*SpRenderStats` | - |

### Class `SpRenderAuto`

*Implements:* `SpRenderBackend`

**Properties:**

| Property | Type | Description |
| :------- | :--- | :---------- |
| `active_kind` | `i32` | - |
| `sw_state` | `*SpCanvasBackendState` | - |
| `gl_state` | `*SpGLBackendState` | - |

#### Methods

##### `init`

```sph
fn init(prefer_opengl: bool, canvas: *SpCanvas, gl_ctx: *SpGLContext, tex_mgr: *SpTextureManager, w: i32, h: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `prefer_opengl` | `bool` | - |
| `canvas` | `*SpCanvas` | - |
| `gl_ctx` | `*SpGLContext` | - |
| `tex_mgr` | `*SpTextureManager` | - |
| `w` | `i32` | - |
| `h` | `i32` | - |

##### `destroy`

```sph
fn destroy()
```

##### `is_opengl`

```sph
fn is_opengl(): bool
```

**Returns:** `bool`

##### `begin_frame`

```sph
fn begin_frame(clear_color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `clear_color` | `i32` | - |

##### `end_frame`

```sph
fn end_frame()
```

##### `set_viewport`

```sph
fn set_viewport(rect: *SpRecti)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rect` | `*SpRecti` | - |

##### `set_camera`

```sph
fn set_camera(cam: *SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `*SpCamera2D` | - |

##### `set_texture_manager`

```sph
fn set_texture_manager(mgr: *SpTextureManager)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |

##### `draw_quad`

```sph
fn draw_quad(cmd: *SpRenderQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderQuadCmd` | - |

##### `draw_textured_quad`

```sph
fn draw_textured_quad(cmd: *SpRenderTexQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderTexQuadCmd` | - |

##### `draw_line`

```sph
fn draw_line(cmd: *SpRenderLineCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderLineCmd` | - |

##### `draw_circle`

```sph
fn draw_circle(cmd: *SpRenderCircleCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderCircleCmd` | - |

##### `draw_text`

```sph
fn draw_text(cmd: *SpRenderTextCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderTextCmd` | - |

##### `flush_batches`

```sph
fn flush_batches()
```

##### `get_stats`

```sph
fn get_stats(out_stats: *SpRenderStats)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `out_stats` | `*SpRenderStats` | - |

## Interfaces

### Interface `SpGameApp`

**Methods:**

#### `on_init`

```sph
fn on_init(ctx: *SpEngineContext): Result<bool, SpError>
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpEngineContext` | - |

**Returns:** `Result<bool, SpError>`

#### `on_fixed_update`

```sph
fn on_fixed_update(ctx: *SpEngineContext, fixed_dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpEngineContext` | - |
| `fixed_dt` | `f32` | - |

#### `on_update`

```sph
fn on_update(ctx: *SpEngineContext, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpEngineContext` | - |
| `dt` | `f32` | - |

#### `on_render`

```sph
fn on_render(ctx: *SpEngineContext)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpEngineContext` | - |

#### `on_shutdown`

```sph
fn on_shutdown(ctx: *SpEngineContext)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ctx` | `*SpEngineContext` | - |

### Interface `SpJobTask`

**Methods:**

#### `run`

```sph
fn run(arg: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `arg` | `i32` | - |

### Interface `SpNativeStub`

**Methods:**

#### `invoke`

```sph
fn invoke(args: *SpGlCallArgs)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `args` | `*SpGlCallArgs` | - |

### Interface `SpRenderBackend`

**Methods:**

#### `begin_frame`

```sph
fn begin_frame(clear_color: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `clear_color` | `i32` | - |

#### `end_frame`

```sph
fn end_frame()
```

#### `set_viewport`

```sph
fn set_viewport(rect: *SpRecti)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `rect` | `*SpRecti` | - |

#### `set_camera`

```sph
fn set_camera(cam: *SpCamera2D)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cam` | `*SpCamera2D` | - |

#### `set_texture_manager`

```sph
fn set_texture_manager(mgr: *SpTextureManager)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `mgr` | `*SpTextureManager` | - |

#### `draw_quad`

```sph
fn draw_quad(cmd: *SpRenderQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderQuadCmd` | - |

#### `draw_textured_quad`

```sph
fn draw_textured_quad(cmd: *SpRenderTexQuadCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderTexQuadCmd` | - |

#### `draw_line`

```sph
fn draw_line(cmd: *SpRenderLineCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderLineCmd` | - |

#### `draw_circle`

```sph
fn draw_circle(cmd: *SpRenderCircleCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderCircleCmd` | - |

#### `draw_text`

```sph
fn draw_text(cmd: *SpRenderTextCmd)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `cmd` | `*SpRenderTextCmd` | - |

#### `flush_batches`

```sph
fn flush_batches()
```

#### `get_stats`

```sph
fn get_stats(out_stats: *SpRenderStats)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `out_stats` | `*SpRenderStats` | - |

### Interface `SpEventListener`

**Methods:**

#### `on_event`

```sph
fn on_event(ev: SpEvent): bool
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `ev` | `SpEvent` | - |

**Returns:** `bool`

### Interface `SpCompLifecycleHandler`

**Methods:**

#### `on_comp_enable`

```sph
fn on_comp_enable(id: SpEntityId, comp_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |

#### `on_comp_disable`

```sph
fn on_comp_disable(id: SpEntityId, comp_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |

#### `on_comp_destroy`

```sph
fn on_comp_destroy(id: SpEntityId, comp_id: i32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `id` | `SpEntityId` | - |
| `comp_id` | `i32` | - |

### Interface `SpScene`

**Methods:**

#### `on_load`

```sph
fn on_load(env: *SpSceneEnv): Result<bool, SpError>
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `env` | `*SpSceneEnv` | - |

**Returns:** `Result<bool, SpError>`

#### `on_enter`

```sph
fn on_enter(env: *SpSceneEnv)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `env` | `*SpSceneEnv` | - |

#### `on_exit`

```sph
fn on_exit(env: *SpSceneEnv)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `env` | `*SpSceneEnv` | - |

#### `on_update`

```sph
fn on_update(env: *SpSceneEnv, dt: f32)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `env` | `*SpSceneEnv` | - |
| `dt` | `f32` | - |

#### `on_render`

```sph
fn on_render(env: *SpSceneEnv)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `env` | `*SpSceneEnv` | - |

#### `on_unload`

```sph
fn on_unload(env: *SpSceneEnv)
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `env` | `*SpSceneEnv` | - |

### Interface `SpBtLeafEval`

**Methods:**

#### `eval_leaf`

```sph
fn eval_leaf(leaf_id: i32, ctx: *void): i32
```

**Parameters:**

| Name | Type | Description |
| :--- | :--- | :---------- |
| `leaf_id` | `i32` | - |
| `ctx` | `*void` | - |

**Returns:** `i32`

## Enums

### Enum `SpEaseKind`

**Variants:**

| Variant | Value | Description |
| :------ | :---- | :---------- |
| `Linear` | `0` | - |
| `QuadIn` | `1` | - |
| `QuadOut` | `2` | - |
| `QuadInOut` | `3` | - |
| `CubicIn` | `4` | - |
| `CubicOut` | `5` | - |
| `CubicInOut` | `6` | - |
| `SineIn` | `7` | - |
| `SineOut` | `8` | - |
| `SineInOut` | `9` | - |
| `BackIn` | `10` | - |
| `BackOut` | `11` | - |
| `BounceOut` | `12` | - |

---

