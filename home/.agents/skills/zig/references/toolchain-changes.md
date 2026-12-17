# Zig toolchain changes

Read this reference when the task depends on version-sensitive Zig syntax,
standard-library APIs, build configuration, package metadata, testing, fuzzing,
I/O, concurrency, or C translation.

## Version policy

- Compare `zig version` with CI and the toolchain manager. The manifest's
  `minimum_zig_version` is a floor, not the compiler selected by CI.
- For new projects, check the official downloads for the latest compatible
  stable release. Verify the API names and flags below against that release.
- For existing projects, preserve the pin unless an upgrade is in scope. Then
  move to the latest compatible stable release after reading every skipped
  release note and compiling representative code. Run `zig fmt` after the
  upgrade; it rewrites some renamed builtins automatically.
- Use master documentation only for a project pinned to a development build.

## Review areas

- Container initialization, allocator arguments, ownership transfer, and
  deinitialization, including `BufferFirstAllocator` and `SafeAllocator`.
- Type-creation and reflection builtins, lazy declaration and field resolution,
  compile-time timing flags, and declaration-reference test helpers.
  `@hasDecl` reports only public declarations.
- `@bitCast` on arrays and vectors, which reinterprets logical bit order and can
  change results without a compile error. Audit every such cast during an
  upgrade.
- Optimize-mode names (`debug`, `safe`, `fast`, `small`) in `build.zig`, CI
  flags, and `==` comparisons against `std.lang.Optimize`.
- Entry-point forms, filesystem, process, reader/writer, `std.Io`, future,
  batch, cancellation, synchronization, and concurrency APIs.
- `build.zig` APIs, package identity, names, fingerprints, hashes, package paths,
  local overrides, cache layout, and minimum Zig version fields.
- Allocation-failure helpers, fuzz callback types, fuzz command flags, corpus
  replay, and test-runner output requirements.
- Packed and extern layout, vectors, pointer alignment, generated bindings, and
  every supported ABI affected by the change.

## Compiler-specific examples

Look up these spellings and semantics in the pinned compiler before copying
them into source or CI. Older releases can use different names.

- Check optimize flags such as `-Ofast` and `-Osmall` against compiler help.
  Verify runtime safety per module, including local overrides.
- For target queries, check `@import("builtin").target` and its `.cpu`,
  `.os`, `.abi` and `.ofmt` fields. Check `@splat` for repeated array values.
- For integer-backed enums, verify `@backingInt` and `@fromBackingInt` or the
  selected release's equivalents. Validate external values before conversion.
- Check `@bitCast` on arrays and vectors with known bytes on the target.
  Logical element order can differ from a raw memory reinterpretation.
- Some safe builds diagnose `ArrayList` pointer invalidation. Exercise growth
  explicitly even when no diagnostic fires.

## C translation

- Preserve the project's supported C translation mechanism. When using the
  official `translate-c` package as a build dependency, pin a version
  compatible with the selected Zig release and follow that package's API.
- Initialize its `Translator` with the C source, target, optimization, and
  linked-library options, expose `translator.mod` through the root module's
  imports, and consume it with `@import("name")`.
- Use translated source when the generated code needs review or edits. Use the
  build graph when cflags, targets, linked libraries, or generated-module
  ownership must be explicit.
- Match target triples and cflags between translation and final compilation.

## Io futures and cancellation

- Treat every live `std.Io.Future(T)` as a lifecycle obligation. Call `await` or
  `cancel` on every path that owns it, and do not copy or concurrently operate on
  the same live future.
- Both operations return the callee's full result. Deferred cancellation must
  handle errors and release any resource returned when the task completed before
  the cancellation request took effect. Cancellation is also needed to release
  the async task resource on error paths.
- `io.async` is infallible and an `Io` implementation may call the function to
  completion before returning. Use `io.concurrent` only when concurrent caller
  progress is required for correctness, and handle
  `error.ConcurrencyUnavailable` as either unsupported concurrency or temporary
  resource exhaustion.
- For a set of operations, `Batch.awaitAsync` lets the implementation choose
  whether to run them concurrently and cannot fail with
  `error.ConcurrencyUnavailable`; `Batch.awaitConcurrent` requires concurrency.
  Drain completions with `next`.

## Failure testing

- When allocation-failure cleanup is contractual, test it with
  `std.testing.checkAllAllocationFailures` and satisfy its determinism and reset
  requirements. Do not ignore incomplete failure coverage.
- To exercise `errdefer` paths for errors other than OOM, inject failures at
  named points with a test-only helper such as Tripwire (single file,
  `src/tripwire.zig` in the Ghostty repository). Its checks compile to nothing
  outside tests. Loop over every failure point and let `std.testing.allocator`
  catch missing cleanup.

## Verification

- Compile changed examples with the selected compiler when available.
- Start with affected tests. Add modes, targets, and release artifacts when
  relevant to the upgrade. Benchmark only when performance is at issue.
- Distinguish compile-only foreign-target checks from tests that executed.

## Sources

- Versioned language and standard-library docs:
  `https://ziglang.org/documentation/`
- Downloads and release notes: `https://ziglang.org/download/`
- Build-system guide: `https://ziglang.org/learn/build-system/`
- Official C translation package:
  `https://codeberg.org/ziglang/translate-c`

## Background reading

- TigerBeetle architecture and deterministic simulation (code pinned to Zig
  0.16.0): `https://github.com/tigerbeetle/tigerbeetle/tree/main/docs`
- Tripwire error-injection testing (2026-01, sample code predates Zig 0.17):
  `https://mitchellh.com/writing/tripwire`
- Ghostty memory-leak case study on allocation provenance (2026-01):
  `https://mitchellh.com/writing/ghostty-memory-leak-fix`
- Conditionally disabling code with comptime (2024-09; read `builtin.os` as
  `builtin.target.os`): `https://mitchellh.com/writing/zig-comptime-conditional-disable`
- Tagged union subsets with comptime (2024-09; uses `@Type`, which the
  type-creation builtins replace):
  `https://mitchellh.com/writing/zig-comptime-tagged-union-subset`
- Andrew Kelley's writing: `https://andrewkelley.me/`
