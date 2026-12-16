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
