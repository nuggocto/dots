---
name: c
description: >
  Production-grade C guidance focused on arena-based lifetimes, length-based
  strings, explicit undefined-behavior control, errors as values, multi-core
  data partitioning, and hardened, sanitized builds. Use when working with C
  code, .c/.h files, C libraries, CLIs, systems or game code, Makefiles or
  CMake projects that build C, or gcc/clang C toolchains.
license: MIT
metadata:
  version: "1.1.0"
---

# C

Use this skill for C applications, libraries, tools, and systems code. Prefer
the repository's established style, standard level, build system, and
allocation policy over generic defaults. This skill covers C only; for C++
translation units, follow that codebase's own conventions.

Check the build's language mode, oldest supported compiler, target headers,
and C library before using a feature. For new projects, check current stable
compiler releases and prefer explicit C23 mode (`-std=c23`) where the targets
support it. Preserve existing dialects and extension policies. Probe uncertain
features with the actual target flags, including any feature-test macros.

For new code, and for codebases without an established style, default to the
base-layer style from Ryan Fleury's writing and the RAD Debugger codebase:
arenas, length-based strings, zero-initializable structs, nil sentinels, and
multi-core code organized by lane. These are one experienced practitioner's
choices, not language rules. When a repository already uses `malloc`/`free`
ownership, GLib, kernel style, or another convention, follow it. For the
patterns in detail, read `references/base-layer.md`.

## Workflow

1. Identify the artifact and constraints: executable or library, supported
   compilers and platforms, standard level, ABI promises, threading, and
   latency, memory, and binary-size budgets.
2. Start with the build files, entry points, public headers, tests, and CI.
   Follow includes and callers until ownership, lifetimes, error flow, and data
   layout are clear.
3. Preserve existing modules, allocators, build steps, and warning policy unless
   they are unsafe, broken, or block the request.
4. Before editing, account for every allocation, pointer into resizable
   storage, file descriptor, thread, and external buffer the change touches.
5. Make the smallest change that keeps lifetimes, errors, and data flow visible.
6. Build the affected targets with the project's warning policy and run the
   relevant tests. Expand for specific risks or required project checks.

## Default posture

- Prefer plain structs, functions, and explicit data flow over callback webs,
  macro frameworks, and opaque abstraction layers.
- Prefer a valid zero-initialized state. Use `{0}` for portable aggregate
  initialization or `{}` in C23. Do not assume zero bytes encode every type's
  zero value.
- Keep internal functions and globals `static`. Expose a small public header per
  library.
- Avoid hidden allocation, global mutable state, and work at load time.
- Do not add macros, code generation, custom allocators, or threads before a
  concrete correctness or measured performance need.

## Memory and lifetimes

- Group allocations by lifetime instead of pairing a `free` with every `malloc`.
  Give each lifetime (process, frame, request, parse, task) an arena and release
  it in one place.
- Functions that allocate take the destination `Arena *` as a parameter, so the
  caller chooses the lifetime. Results live in that arena; document this in the
  function name or header comment.
- Use per-thread scratch arenas with temporary begin/end markers for
  intermediate data. When the caller passes an output arena, request a scratch
  arena that differs from it so the scratch reset cannot free the result.
- Reserve large virtual ranges and commit on demand when the platform supports
  it, so arenas rarely need chaining or resizing.
- Check sizes before allocating. Use `ckd_add` and `ckd_mul` when the target
  provides C23 `<stdckdint.h>`; otherwise check the bounds before arithmetic.
- Pointers into resizable arrays become invalid when they grow. Store indexes or
  generation-checked handles for long-lived references.
- At `malloc`/`free` boundaries (libraries you call, or a codebase that uses
  them), document ownership per pointer, free exactly once, and check
  `realloc` into a temporary so the original survives failure.

## Strings and buffers

- Represent strings as a pointer and a length (`String8` style). Slicing is then
  free and strings can live in arenas. Produce NUL-terminated copies only at
  libc, OS, and foreign-API boundaries.
- Never use `gets`, `strcpy`, `strcat`, `sprintf`, or unbounded `scanf`. Use
  `memcpy` with checked sizes, or `snprintf` and check its return for
  truncation.
- Treat every length read from input as untrusted. Validate it against the
  buffer before indexing, copying, or allocating.
- Format length-based strings with `"%.*s"` and an `int` length, checking the
  length fits.

## Errors and assertions

- Return errors as values: a status enum, a result struct with an `ok` or error
  field, or the nil sentinel for "not found". Mark functions whose result must
  be checked with `[[nodiscard]]` where supported.
- Check the return value of every libc and system call that can fail, and read
  `errno` immediately after the failing call.
- Prefer nil sentinels to NULL for lookups and tree or list links: return a
  pointer to a shared, zeroed, read-only object so callers can read through it
  without branching. Keep NULL checks at API boundaries.
- Use `assert` and `static_assert` for invariants. `NDEBUG` removes `assert`, so
  keep its expression free of required side effects and never use it to
  validate input.
- When arenas do not cover a resource (file descriptors, locks, foreign
  handles), release it on every path, using a single cleanup label when a
  function acquires several.

## Undefined behavior and integers

- Treat undefined behavior as a correctness bug even when the output looks
  right: signed overflow, out-of-range shifts, out-of-bounds access, reading
  uninitialized memory, use after free, misaligned access, and data races.
- Reinterpret bytes with `memcpy` or a union, not by casting between unrelated
  pointer types; casting breaks strict aliasing.
- Compile with `-Wconversion -Wsign-conversion` and fix narrowing and
  signed/unsigned mixing explicitly. Use fixed-width types (`uint32_t`,
  `int64_t`) for data formats and `size_t` at libc boundaries.
- Do not rely on implementation-defined behavior (struct layout, `char`
  signedness, enum size) across an ABI or file format without a
  `static_assert`.

## Types and data

- Use C23 features when the standard level allows: `bool`, `nullptr`,
  `constexpr`, `typeof`, `static_assert`, `[[nodiscard]]`, `[[fallthrough]]`,
  `[[maybe_unused]]`, enums with a fixed underlying type
  (`enum Kind : uint8_t`), `#embed`, and `memset_explicit`.
- Model variants as a tagged union: a kind enum plus a union, and switch over
  every kind with `-Wswitch-enum`.
- Lay out hot data as arrays of plain structs or as struct-of-arrays, chosen
  from the access pattern, not object hierarchies with pointers between them.
- Avoid variable-length arrays (`-Wvla`). Use flexible array members with
  `-fstrict-flex-arrays=3` so bounds checking still applies.
- Prefer `static inline` functions to function-like macros. When a macro is
  necessary, parenthesize every argument and the result, and evaluate each
  argument once.
- Generate repetitive tables (enums with names, opcode lists) with X-macros or a
  small metaprogram rather than maintaining parallel lists by hand.

## Concurrency

- For parallel workloads, partition data across workers and size the pool to
  the workload and available CPU budget. Keep small serial paths simple.
- Organize writes so each lane writes only its own data; shared mutable state
  needs atomics or locks with a stated reason.
- Use `<stdatomic.h>` with explicit memory orders and a comment for each
  non-`seq_cst` order. Never use `volatile` for synchronization.
- Give every thread an owner, a stop condition, and a join point.

## Build and toolchain

- Keep the build reproducible and the flags in one place. Generate
  `compile_commands.json` for clangd and clang-tidy.
- Unity builds (one translation unit that `#include`s the `.c` files) suit
  applications and speed up full rebuilds; libraries still need a public
  header and separately compilable sources.
- For compiler, CI, tooling, sanitizer, or hardening changes, read
  [references/build-and-hardening.md](references/build-and-hardening.md).

## Security boundaries

- Bound input, output, decompression, recursion, allocation, and work per
  request before expensive processing. Parse untrusted formats field by field;
  struct layout is not a wire format.
- Treat paths as traversal boundaries, outbound requests as SSRF boundaries, and
  process arguments as injection boundaries: use `execve`-style argument
  vectors, never `system` or shell strings with untrusted input.
- Use the platform's secure random source for secrets. Erase them with
  `memset_explicit` where available or the platform's secure erase routine.
- Review vendored code and generated headers as supply-chain inputs.

## Performance

- Measure the release build with production-like data before optimizing, and
  report the compiler, flags, and CPU.
- Improve data layout, allocation count, copies, and I/O batching before
  micro-optimizing. Use `perf` or the platform profiler for attribution.
- Do not assume `inline`, manual SIMD, or unchecked access is faster; prove it
  with a representative benchmark.

## Testing and verification

- Use the repository's test framework or small test executables that return
  nonzero on failure.
- For memory, bounds, or arithmetic changes, run affected tests under ASan
  and UBSan where supported. For synchronization changes, use a separate
  TSan build. Exercise the failure path, not just compilation.
- For changed parsers or decoders, test malformed and boundary inputs. Use
  the existing fuzzer when relevant, bound the run, and retain regressions.
- Run `clang-tidy` and GCC's `-fanalyzer` when the repository configures them;
  treat their findings as leads to confirm, not proof.
- For packaging, startup, or ABI changes, run the installed binary or link and
  run a small consumer against the shipped library.

## Guardrails

- Do not convert a codebase's existing ownership style to arenas, or its
  strings to `String8`, as incidental cleanup.
- Do not silence a sanitizer, warning, or analyzer finding without
  understanding the defect it reports.
- Do not present Ryan Fleury's project choices as universal C requirements.

## Primary references

- N3220, the freely available working draft closest to C23:
  `https://www.open-std.org/jtc1/sc22/wg14/www/docs/n3220.pdf`
- WG14 project status: `https://www.open-std.org/jtc1/sc22/wg14/www/projects.html`
- C reference: `https://en.cppreference.com/w/c`
- OpenSSF compiler hardening guide:
  `https://best.openssf.org/Compiler-Hardening-Guides/Compiler-Options-Hardening-Guide-for-C-and-C++.html`
- Ryan Fleury, Untangling Lifetimes: The Arena Allocator (2022-09):
  `https://www.dgtlgrove.com/p/untangling-lifetimes-the-arena-allocator`
- Ryan Fleury, Enter The Arena (talk, posted 2024-05):
  `https://www.dgtlgrove.com/p/enter-the-arena-talk`
- Ryan Fleury, Multi-Threading & Mutation (2024-03):
  `https://www.dgtlgrove.com/p/multi-threading-and-mutation`
- Ryan Fleury, Multi-Core By Default (2025-10):
  `https://www.dgtlgrove.com/p/multi-core-by-default`
- RAD Debugger base layer (Fleury's C conventions in practice):
  `https://github.com/EpicGamesExt/raddebugger/tree/master/src/base`
- gingerBill, Memory Allocation Strategies (C examples, 2019–2021):
  `https://www.gingerbill.org/series/memory-allocation-strategies/`

## Reporting

Summarize the result and the checks you ran. Mention compatibility limits,
trade-offs, or unverified behavior when they affect the user.
