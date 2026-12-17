# Go toolchain upgrades

Read this reference when changing the Go toolchain, `go` or `toolchain`
directives, GODEBUG settings, or code whose behavior depends on the toolchain.

## Version policy

- Preserve the repository's declared support floor unless the task includes an
  upgrade.
- For new projects, select the latest stable Go release.
- For supported lines, use the latest patch release. Check
  `https://go.dev/doc/devel/release` at execution time rather than copying a
  patch number from this file.
- Read the release notes for every skipped minor release and inspect security
  fixes for the selected patch.

## Version-sensitive choices

Check the file's effective language version and the oldest supported toolchain
separately. Verify syntax such as `new(expression)` and generic methods against
the selected language specification before using them. Check the project's
vet configuration for `stdversion` diagnostics.

| Task | Option to check | Earlier toolchains |
| --- | --- | --- |
| Join non-panicking tasks without results | `sync.WaitGroup.Go` (1.25+) | Call `Add` before launching and defer `Done` inside the goroutine. |
| Test timing behavior | `testing/synctest` (1.25+) | Inject a clock and synchronize explicitly. |
| Keep test artifacts | `t.ArtifactDir()` and `go test -artifacts` (1.26+) | Use the project's artifact workflow. |
| Benchmark a loop | `for b.Loop()` (1.24+) | Use `b.N` and account for setup time. |

For fallible tasks using `errgroup.WithContext`, bound fan-out, observe
cancellation and call `Wait`. Do not reuse the derived context after `Wait`.

## Upgrade review

- Treat the `go` directive as more than a toolchain floor. It selects the
  language version for packages in the module, changes `go` command and module
  behavior, is a mandatory minimum toolchain, and must be at least the `go`
  version required by dependencies.
- Review effective GODEBUG defaults as part of a `go` directive or toolchain
  change. Toolchain defaults are amended to match the main module or workspace
  `go` version, then overridden by `godebug` or `//go:debug` directives. Use
  `go list -f '{{.DefaultGODEBUG}}'` on affected main packages to inspect the
  compiled defaults. A removed setting is accepted only at its final default
  value; any older value fails the build, so delete those directives instead of
  trying to restore removed behavior.
- Confirm that `GOTOOLCHAIN`, CI images, local tooling, release builders, and
  production use the intended version.
- Run the existing test, race, static-analysis, benchmark, cgo, platform, and
  build-tag matrix affected by the upgrade.
- Regression-test public `net/http`, `ServeMux` redirects, request methods and
  bodies, virtual hosts, cookies, proxies, URL rejection, TLS interoperability,
  crypto, JSON, and parser behavior when they are public contracts. Prefer
  fixing incompatible TLS peers over keeping temporary compatibility settings.
- `gofmt` alignment can produce small whitespace diffs after a toolchain
  change, and `compress/flate` output bytes can differ. Do not treat either as
  a behavior change, but update golden files that compare compressed bytes.
- Re-run representative allocation, GC, latency, memory, cgo, and profile checks
  when the toolchain can affect a measured hot path.

## Sources

- Release history and support policy: `https://go.dev/doc/devel/release`
- Toolchain selection: `https://go.dev/doc/toolchain`
- GODEBUG compatibility defaults: `https://go.dev/doc/godebug`
- Release notes: use `https://go.dev/doc/go1.N` for the selected minor release
- Standard library: `https://pkg.go.dev/std`
