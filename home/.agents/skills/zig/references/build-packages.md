# Zig builds and packages

Read this reference when changing the build graph, package metadata, generated
code, test steps, or release artifacts. Resolve APIs from the pinned compiler.

- Treat `build.zig` as code that declares a dependency graph. `zig build` runs
  `build.zig` in a separate configure process and caches the resulting
  configuration. Keep that logic free of untracked side effects: declare file
  and directory reads with the `std.Build.dependOn*` functions, use
  `findProgramLazy` for execution-time program discovery, and poison the cache
  (`findProgram`, `std.Build.Graph.poisonCache`) only deliberately. Do not
  perform build actions while constructing the graph.
- Use `zig build --print-configuration` to inspect the configured graph as ZON.
  For editor or CI tooling that needs to observe or drive the build, use the
  Build Server Protocol (`zig build --listen=-`); a custom build runner is not
  supported.
- Use `standardTargetOptions` and `standardOptimizeOption` when creating a new
  conventional project, unless the artifact intentionally constrains them.
- Do not hardcode `zig-out` or cache paths, mutate source files during a normal
  build, or bypass the graph for generated files.
- `addTest` creates a test compilation artifact; it does not execute tests. For
  host-runnable targets, connect `addRunArtifact` to the test step. For foreign
  targets, run through a configured emulator or system integration when
  execution is required; otherwise label the check as compile-only and never
  report that the tests ran.
- Derive package identity, hashes, fingerprints, local overrides, cache paths,
  and manifest fields from the selected Zig release. Declare an accurate
  `minimum_zig_version`, include all build inputs and licenses in package paths,
  and inspect every manifest or identity change after package commands.
- `zig fetch` fills the global cache; `zig fetch --save` also writes the local
  package directory and updates `build.zig.zon`. `zig build` always fetches
  locally. Override the local package directory with `--pkg-path` or
  `ZIG_LOCAL_PKG_DIR` rather than editing cache paths. Path dependencies cannot
  escape the parent package root.
- Treat generated bindings and source as generated: modify the source header,
  schema, or generator input, then regenerate with the pinned toolchain.
- Keep tests, fuzzers, benchmarks, validation, and release artifacts discoverable
  as named `zig build` steps when the repository build graph owns them.
