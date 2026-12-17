---
name: odin
description: >
  Production-grade Odin guidance focused on explicit allocators, lifetime-grouped
  memory, errors as values, data-oriented types, C interoperability, and
  reliable tooling. Use when working with Odin code, .odin files, odin
  build/run/check/test commands, OLS or odinfmt, or Odin packages, games,
  tools, and libraries.
license: MIT
metadata:
  version: "1.2.0"
---

# Odin

Use this skill for Odin applications, libraries, games, tools, and C bindings.
Prefer the repository's established structure, compiler pin, allocation policy,
and style over generic defaults.

For a local fix, follow the affected procedure, its callers and the owning
package's checks. For allocator changes, leaks, crashes and profiling, see
[allocator and debugging examples](references/diagnostics.md).

Compare `odin version` with the repository's pin in CI, build scripts, or
README. Check APIs against `base` and `core` under the matching `odin root`,
and flags against that compiler's help. Preserve the pin unless upgrading.
For new projects, check the [official releases](https://github.com/odin-lang/Odin/releases)
and pin the latest compatible monthly release including its hotfixes.
For upgrades, build options, or test-runner settings, read
[references/toolchain.md](references/toolchain.md).

Odin's design and gingerBill's writing define its idioms. Treat his articles
as rationale for the defaults below, not as rules that override a repository's
documented choices.

## Workflow

1. Identify the artifact and constraints: executable or library, pinned
   compiler, targets, foreign libraries, threading, latency, memory, and
   binary-size budgets.
2. Start with the package directories, entry point, build scripts, tests,
   foreign bindings, and CI. Follow imports and callers until allocator
   ownership, error flow, and data layout are clear.
3. Preserve existing packages, allocators, `vendor` dependencies, build flags,
   and target policy unless they are unsafe, broken, or block the request.
4. Before editing, account for every allocation, view into a dynamic array or
   map, thread, and foreign handle affected by the change.
5. Make the smallest change that keeps ownership, errors, and data flow visible.
6. Run `odin check` and the affected package tests using the repository's
   flags. Expand for changed targets, release behavior, or required checks.

## Default posture

- Prefer plain procedures, structs, enums, unions, and explicit control flow
  over class hierarchies, callbacks, and generic frameworks.
- Make the zero value a useful empty state. Odin zero-initializes declarations;
  use `---` (uninitialized) only when every read is provably preceded by a
  write, and keep that proof local.
- Use `distinct` types for identifiers, handles, and units that must not mix.
- Use signed `int` for counts, lengths, and indexes, as `len` does. Use unsigned
  types for bit patterns, hardware values, and intentional modular arithmetic.
- Prefer `core` and `vendor` packages. Copy third-party Odin code into the
  repository (vendoring) rather than adding a package manager; review it as
  your own code.
- Do not add parametric polymorphism, `using`, `#force_inline`, custom
  allocators, or threads before a concrete correctness, API, or measured
  performance need.

## Style and packages

- Run `odinfmt` and `-strict-style` when the repository uses them. The `core`
  library convention is `snake_case` for procedures and variables, `Ada_Case`
  for types, and `SCREAMING_SNAKE_CASE` for constants.
- A directory is a package. Keep packages cohesive, mark internals with
  `@(private)` or `#+private`, and select platform files with `#+build` tags
  or `_linux.odin`-style file suffixes.
- Use `#config` with `-define:NAME=value` for build-time options, and
  `-collection:name=path` for shared or vendored code outside the package tree.
- Use `cast(T)` for value conversions and `transmute(T)` only to reinterpret
  bits; `-vet-cast` flags redundant casts and `transmute` where `cast` suffices.

## Memory and allocators

- Group objects in an arena when they share a release point. Use a
  `core:mem/virtual.Arena` (`virtual.arena_init_growing` or
  `virtual.arena_init_static`, then `virtual.arena_allocator(&arena)`) for data
  that dies together, and `arena_temp_begin` / `arena_temp_end` for nested
  scratch lifetimes. `core:mem.Arena` is a plain bump allocator with no
  allocator wrapper; reach for it only when you implement one.
- Use `context.temp_allocator` for per-frame, per-request, or per-command
  scratch data, and reset it at that boundary with
  `free_all(context.temp_allocator)`. For a narrower scope, use
  `runtime.DEFAULT_TEMP_ALLOCATOR_TEMP_GUARD()`. Never keep temp-allocated data
  past the reset.
- Procedures that allocate take an `allocator` parameter, usually
  `allocator := context.allocator`, and document who frees the result. Add
  `#+vet explicit-allocators` to a file when callers must always pass one.
- Pair `make` with `delete` and `new` with `free`, using the same allocator. Put
  `defer` directly after a successful acquisition. `delete` on a `[dynamic]` or
  `map` uses the allocator recorded in the container, while `delete` on a plain
  slice takes the allocator as its second argument.
- Returning `out[:]` from a `[dynamic]` value discards that container's
  allocator, so the caller can no longer free it correctly. Return the
  `[dynamic]` itself when the caller owns it, or return a slice with an
  explicit allocator and say in the header comment who frees it.
- Appending to a `[dynamic]` array or inserting into a `map` can move storage.
  Do not keep pointers or slices into them across mutation; store indexes or
  handles (`core:container/handle_map`) instead.
- Use fixed-capacity `[dynamic; N]T` or `core:container/small_array` when the
  maximum count is known.
- The compiler's escape analysis warns when a pointer to stack memory can
  outlive its frame. Fix the lifetime instead of silencing the warning with a
  `rawptr` cast or `transmute`.

## The context

- `context` exists so callers can intercept third-party code: its allocator,
  temp allocator, logger, and assertion handler. It is not a general way to
  avoid passing parameters; pass your own dependencies explicitly.
- Override `context.allocator` or `context.logger` around a call into code that
  does not take an allocator or logger parameter.
- In debug builds and tests, wrap `context.allocator` in `mem.Tracking_Allocator`
  and report leaks and bad frees at exit. Its imports are only used inside
  `when ODIN_DEBUG`, so run `odin check -debug`; without `-debug` the imports
  look unused to `-vet` and the block is not compiled at all.
- Procedures with the `"c"` calling convention have no context. When C calls
  back into Odin code that may allocate, log, or assert, set
  `context = runtime.default_context()` (or a stored context) at the top. Do
  not mark Odin procedures `"contextless"` just to avoid the context.
- Each thread gets its own context and its own default temp allocator. Set the
  allocator and logger a thread needs in its procedure, and follow
  `core:thread`'s documentation for destroying the default temp allocator when
  the thread ends.

## Errors, assertions, and safety

- Errors are values. Return the error or `ok` as the last result, propagate with
  `or_return`, provide fallbacks with `or_else`, and use `or_break` /
  `or_continue` in loops. Odin has no exceptions.
- Model distinct failures with an `enum` or `union` error type, and compare
  against `nil` or `.None` rather than parsing messages.
- Mark procedures whose results must be used with `@(require_results)`.
- Use `Maybe(T)` or a `(value, ok)` pair for optional results; unwrap with
  `if v, ok := m.?; ok { ... }`, and use `or_else` only with a fallback of the
  same type. Pointers can be `nil`; check them at boundaries instead of
  building wrapper types to forbid `nil`.
- Use `assert` for internal invariants and `panic` for programmer defects only.
  `-disable-assert` removes assertions, so keep their expressions free of
  required side effects. Validate external input with ordinary control flow.
- Bounds checks are on by default. Use `#no_bounds_check` only on a measured hot
  loop with a local proof, and never ship `-no-bounds-check` for code that
  handles untrusted input.

## Data and types

- Use `enum` with enumerated arrays (`[Enum]T`) and `bit_set` for flag sets
  instead of integer constants. An enumerated array is indexed by the enum
  value, so `for label, state in table` yields the label first and the state
  second.
- Use tagged `union` types with `switch v in u`. Use `#partial switch` only when
  ignoring the remaining variants is intentional.
- Use `#soa` on a container or field type (`particles: #soa[dynamic]Particle`)
  when hot loops read a few fields across many elements, and `bit_field` for
  packed bit layouts.
- Use `using` only for deliberate struct embedding (subtype-style field access).
  Avoid `using` on procedure parameters and blocks; `-vet` flags `using`
  statements.
- Use parametric polymorphism (`$T`, `where` clauses) when it removes real
  duplication, and procedure groups sparingly for overloading.
- `string` is an immutable UTF-8 byte slice that does not own its memory. Build
  strings with `strings.Builder`, and use `cstring` only at C boundaries.

## Concurrency

- Give every thread an owner, a stop condition, and a join point. Use
  `core:thread` for threads and `core:sync` for `Mutex`, `Wait_Group`,
  `Barrier`, channels, and atomics.
- Prefer partitioning data so each thread writes its own slice and joins at a
  barrier over sharing mutable state behind locks.
- Allocators are not thread-safe unless documented. Give each thread its own
  arena, or wrap a shared allocator in `mem.Mutex_Allocator`.
- Fix atomic ordering diagnostics. Check the pinned compiler for support
  before using `-vet-atomic-access` to reject mixed access.
- Use `core:nbio` for non-blocking I/O instead of a thread per connection.

## C and foreign code

Make calling conventions, ownership, and lifetimes explicit at every foreign
boundary. For `foreign import`, bindings, callbacks, and `vendor` libraries,
read [references/foreign.md](references/foreign.md).

## Security boundaries

- Bound input sizes, recursion, allocation, and work per request or frame
  before expensive processing.
- Treat paths as traversal boundaries, outbound requests as SSRF boundaries, and
  foreign libraries as memory-safety boundaries.
- Use `core:crypto` (`crypto.rand_bytes` for secrets) instead of hand-written
  primitives or `core:math/rand`.
- For Linux releases, check the binary's PIE and RELRO settings. Consider
  `-stack-protector:strong` where supported for untrusted input.

## Testing and verification

- Write tests as `@(test)` procedures taking `^testing.T`, using `testing.expect`,
  `testing.expect_value`, and `log` for diagnostics.
- Cover the changed contract, including relevant bounds, observable errors,
  and cleanup on allocation failure.
- For lifetime or concurrency changes, exercise the affected path under
  `-sanitize:address` or `-sanitize:thread` respectively, where supported.
- For packaging, startup, or foreign library changes, run the shipped
  executable or load the library from a consumer program.

## Guardrails

- Do not translate C++ RAII, Rust ownership, or Go interfaces mechanically into
  Odin; model lifetimes with allocators and plain data.
- Do not hide allocation inside procedures that take no allocator and do not
  document which allocator they use.
- Do not present gingerBill's opinions as language rules when the repository
  has documented different choices.

## Primary references

- Odin overview: `https://odin-lang.org/docs/overview/`
- Package documentation: `https://pkg.odin-lang.org/`
- Releases and notes: `https://github.com/odin-lang/Odin/releases`
For background on these idioms, see [the reading list](references/toolchain.md#design-background).

## Reporting

Summarize the result and the checks you ran. Mention compatibility limits,
trade-offs, or unverified behavior when they affect the user.
