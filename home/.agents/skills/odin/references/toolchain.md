# Odin toolchain and upgrades

Read this reference when choosing, pinning, or upgrading the Odin compiler, or
when changing build flags, vet settings, or CI.

## Version policy

- Run `odin version` and `odin report` first, and inspect the repository's pin
  in CI, build scripts, or the README.
- For new projects, use the latest monthly release from
  `https://github.com/odin-lang/Odin/releases` compatible with the target.
  Check for a superseding hotfix and record the exact tag.
- Distribution packages can lag the upstream release. When the repository
  requires a newer compiler, install the official release archive or build from
  source, and record the version in CI.
- Pin the same compiler, OLS, and `odinfmt` versions locally and in CI. OLS
  releases track the compiler; a mismatched pair can report errors the
  compiler does not.
- Use nightly builds only when the repository pins one.

## Upgrade review

- Read every release note between the pinned and target versions. Monthly
  releases change `core` APIs, `fmt` output, default flags, and checks; the
  notes mark breaking changes.
- Check the affected packages with the repository's vet and style options.
  Run the CI jobs affected by the upgrade and any required full suite.
- Expect new vet, escape-analysis, and atomic-ordering diagnostics after an
  upgrade. Fix the code they point at instead of disabling the check.
- Re-run representative benchmarks at the shipped optimization level
  (`-o:speed` or `-o:size`) when the upgrade touches the backend or `core`
  containers you use.

## Test runner

- Check memory tracking and supported defines in the pinned test runner. Use
  `-define:ODIN_TEST_FAIL_ON_BAD_MEMORY=true` in CI to fail on memory errors and
  `-define:ODIN_TEST_RANDOM_SEED=<n>` to reproduce a randomized failure.

## Build flags

- `-debug` adds debug information and defines `ODIN_DEBUG`; it implies
  `-o:none`. Release builds use `-o:speed` or `-o:size`; use `-o:aggressive`
  only with the caution `odin help build` asks for, and measure it.
- `-vet` enables the unused, shadowing, and `using` checks. Add
  `-vet-unused-procedures`, `-vet-cast`, `-vet-style`, or `-vet-tabs` when the
  repository wants them, and `-warnings-as-errors` in CI.
- `-strict-style` matches the compiler's own style (1TBS braces, trailing
  commas, no needless semicolons). Use `-vet-style -vet-semicolon` for a looser
  check.
- `-sanitize:address`, `-sanitize:memory`, and `-sanitize:thread` enable the
  LLVM sanitizers; `-stack-protector:strong` adds stack canaries.
- `-bedrock` disables maps, 128-bit integers, RTTI, non-constant globals,
  `@(init)`/`@(fini)`, and the default `core`/`vendor` collections, for
  freestanding or tightly controlled builds.
- `-target:<os_arch>` and `-subtarget:` select cross targets; label a
  foreign-target build as compile-only unless it ran on that target.

## Sources

- Install and build from source: `https://odin-lang.org/docs/install/`
- Releases and notes: `https://github.com/odin-lang/Odin/releases`
- Compiler flags: `odin help build`

## Design background

- gingerBill, Memory Allocation Strategies (2019–2021):
  `https://www.gingerbill.org/series/memory-allocation-strategies/`
- gingerBill, context—Odin's Most Misunderstood Feature (2025-12):
  `https://www.gingerbill.org/article/2025/12/15/odins-most-misunderstood-feature-context/`
- gingerBill, Exceptions—And Why Odin Will Never Have Them (2018-09):
  `https://www.gingerbill.org/article/2018/09/05/exceptions---and-why-odin-will-never-have-them/`
- gingerBill, The Fatal Flaw of Ownership Semantics (2020-06):
  `https://www.gingerbill.org/article/2020/06/21/the-ownership-semantics-flaw/`
- gingerBill, Mitigating the Billion Dollar Mistake (2026-01):
  `https://www.gingerbill.org/article/2026/01/11/mitigating-the-billion-dollar-mistake/`
- gingerBill, Package Managers are Evil (2025-09):
  `https://www.gingerbill.org/article/2025/09/08/package-managers-are-evil/`
- gingerBill, Signed By Default Camp (2026-05):
  `https://www.gingerbill.org/article/2026/05/03/signed-by-default/`
