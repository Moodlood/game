# SantientPHP Compiler (`sphc v0.2.2`) Constraints & Best Practices Guide

Building large systems in SantientPHP requires respecting the verified codegen and ABI characteristics of `sphc v0.2.2`:

1. **Avoid Passing/Returning Large Structs by Value**:
   - Allocate large context/manager structs on the heap (`sph_alloc(sizeof(T))`) and pass `*T` pointers instead of returning large structs by value.
   - Copy structs via `memcpy(dst_ptr, &local_val, sizeof(T))` rather than `(*ptr).field = fn_returning_struct()`.
2. **Avoid Nested Structs Inside Dereferenced Pointers**:
   - Accessing `(*ptr).nested_struct.field` or `&((*ptr).nested_struct)` can trigger pointer/offset miscompilation.
   - Flatten nested IDs into scalar pairs (`idx: i32, gen: i32`) or store sub-managers as separate heap pointers (`theme: *SpUiStyle`).
3. **Avoid `SpVec2` and Multi-Word Structs by Value in Multi-Arg Calls**:
   - Prefer `*SpVec2` pointer parameters (e.g. `sp_steer_seek_ptr`) or scalar `x: f32, y: f32` parameters.
4. **Avoid Function Calls as 4th+ Register Arguments at `-O0`**:
   - Store function call results into a local `let v = helper();` before passing as the 4th argument of a multi-argument function.
5. **Interface Method Signatures**:
   - Keep `interface` methods to `<= 2` GPR arguments (e.g., `ctx: *SpEngineContext`, `ev: SpEvent`, `arg: i32`).
6. **Zero-Leak String Handling**:
   - `string + string` calls `malloc` without GC; use `SpFmtBuf` (`framework/core/fmt.sph`) in all per-frame loops, logging, and serialization paths.
7. **Optimization Levels**:
   - Framework tests validate with `-O0` for complex value-struct/interface callers and `-O2` for tight math/ECS/benchmark modules; `build.ps1` and `package.ps1` support both `-O0` and `-O2`/`-O3` with `-g` debug info.

