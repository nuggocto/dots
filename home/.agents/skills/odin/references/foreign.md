# Odin foreign interoperability

Read this reference when adding or changing `foreign import` blocks, C bindings,
callbacks, exported symbols, or `vendor` libraries. Verify against the pinned
compiler and each supported target ABI.

- Check `vendor:` before writing bindings. It ships maintained bindings for
  common libraries (SDL, raylib, Vulkan, OpenGL, stb, and others); match the
  library version the binding expects.
- Declare libraries with `foreign import name "system:lib"` for system
  libraries or a relative path for bundled ones. Custom `-collection` paths work
  in `foreign import` too.
- Put `@(default_calling_convention = "c")` on the `foreign` block, and use
  `link_prefix` or `link_name` instead of renaming by hand.
- Use `core:c` types (`c.int`, `c.size_t`, `c.long`) for C signatures. Their
  sizes follow the target; do not substitute Odin `int`.
- Use `cstring` for NUL-terminated strings and `[^]T` for C pointer-to-many
  parameters. Convert with `strings.clone_to_cstring(s, allocator)` and
  `string(cs)`, and convert a pointer plus length to a slice only after
  validating the pair.
- Specify who allocates and frees every foreign object. Free C memory with the
  library's release function, not an Odin allocator, and never pass
  Odin-allocated memory to a C function that will `free` it.
- Callbacks passed to C use `proc "c"`. If the callback allocates, logs, or
  asserts, set `context = runtime.default_context()` (or a context saved before
  the call) at the top. Keep any user data pointer alive until the library can
  no longer call back.
- Match struct layout exactly: plain Odin structs use C layout, `#packed` and
  `#raw_union` only when the C side does, and `#align(N)` for over-aligned
  types. Check sizes and offsets with `size_of`/`offset_of` assertions.
- Export Odin procedures with `@(export)` and `proc "c"`, and build libraries
  with `-build-mode:dll` or `-build-mode:static`.
- Treat foreign libraries as memory-safety boundaries: test bindings on every
  supported target, and run `-sanitize:address` builds that exercise them.
