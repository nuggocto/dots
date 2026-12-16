---
name: go
description: >
  Production-grade Go guidance focused on idiomatic code, clear architecture
  boundaries, reliability, and testability. Use when working with Go code, .go
  files, go.mod modules, libraries, CLIs, services, APIs, or workers.
license: MIT
metadata:
  author: opencode
  version: "2.5.0"
---

# Go

Use this skill for production-grade Go applications, libraries, services, APIs, workers, and tooling. Apply the backend stack options only when creating or extending a backend service. Prefer the repository's existing patterns over generic defaults.

The `go` directive sets the minimum toolchain and the language semantics. Before consulting APIs, resolve it together with the `toolchain` directive, `GOTOOLCHAIN`, dependency versions, build tags, and CI matrix from `go.mod`, `go.work`, `go.sum`, and automation.

For new projects, check the [Go release history](https://go.dev/doc/devel/release) and choose the latest compatible stable patch. Preserve existing pins and support floors unless upgrading. Check new syntax, standard-library APIs, and tool flags against the oldest applicable toolchain, not just the developer's installation. For upgrades or directive changes, read [references/toolchain-upgrades.md](references/toolchain-upgrades.md).

## Workflow

1. Identify the program shape and constraints: application or library, entrypoint, transport, storage, concurrency model, latency target, and deployment model.
2. Start with manifests, entrypoints, configuration, implementation, tests, migrations, and CI. Follow imports, callers, interface implementations, generated-code inputs, build tags, and deployment configuration until the behavior and compatibility contracts are understood.
3. Preserve established framework and package choices unless they are unsafe, broken, or clearly fighting the request.
4. Make the smallest change that keeps package boundaries, error flow, and ownership easy to follow.
5. Before editing generated code, identify its source and pinned generator, modify the input or template, and review regenerated output for unrelated churn.
6. Format touched Go files and test the affected packages. Expand to dependents, build tags, platforms, or CI checks when the change or project requires it.

## Default posture

- Prefer the standard library and small dependencies.
- Prefer concrete types first; introduce interfaces only for real seams.
- Prefer explicit dependencies, per-call context propagation, and structured service logging.
- Prefer simple package layouts over layered ceremony.
- Do not add abstractions, frameworks, or concurrency machinery before they are needed.

For new backend stack selection or changes to HTTP, persistence, migrations,
logging, startup, or shutdown, read
[references/backend-stack.md](references/backend-stack.md).

Keep packages cohesive and tests beside the code as `*_test.go`. Add layers only when they clarify ownership or isolate a dependency.

## Go conventions

- Use short, concrete, lowercase package names.
- Use Go's `MixedCaps` or `mixedCaps`; exported identifiers begin with an uppercase letter.
- Keep initialisms consistent: `ID`, `HTTP`, `URL`, `JSON`.
- Avoid `Get` for simple field accessors; use it when the method implies lookup or I/O.
- Use `ErrX` for sentinel errors. Name constructors `New` when the package already supplies the type context, `NewX` when it distinguishes among exported types, or use a descriptive factory name when construction semantics matter.
- Use an unexported custom type for context keys.
- Give exported declarations useful doc comments beginning with the declared name. Error strings normally start lowercase and omit terminal punctuation because callers compose them.
- Use generic methods, `new(expression)`, self-referential generic constraints, and nested field selectors as struct literal keys only when the module's `go` directive permits them. Interface methods cannot declare type parameters or be implemented by generic methods. `go test` runs the `stdversion` vet check, which reports standard-library symbols newer than the file's Go version.

## Interfaces, packages, and dependency flow

- Interfaces generally belong where they are consumed. A provider package may own one when the interface itself is a deliberate public contract rather than a wrapper around one implementation.
- Keep interfaces small and behavior-focused.
- Define a small interface in the consuming package when callers need substitutability or a genuine narrow seam; a test alone does not justify a broad interface.
- Make dependencies explicit through parameters or fields. Use constructors when they establish invariants or wire required long-lived dependencies, while preserving useful zero values where practical.
- Keep packages cohesive; split god packages before adding more helpers to them.

## Errors and observability

- Never ignore errors without explicit justification.
- Add context to errors. Wrap with `%w` only when callers should inspect the underlying error; otherwise use `%v` or translate it to a package-owned error. Use `errors.Is` and `errors.As` for documented error chains. Do not wrap a pointer `*E` when `E` itself implements `error`; vet reports it because type checks against `E` then fail.
- Keep transport error mapping in handlers, not in services or repositories.
- Log an operational failure once, at the boundary that handles or terminates it; otherwise return it. Follow the repository's stable structured attribute names.
- Include request-scoped keys such as `request_id`, `user_id`, and `trace_id` when available.
- Do not use `fmt.Println` for operational logs.

## Context and concurrency

- In newly designed APIs that accept `context.Context`, make it the first parameter and name it `ctx`. Preserve required interface, callback, generated, or compatibility-constrained signatures.
- Do not store contexts in structs in new APIs. A documented exception may be justified when preserving API compatibility, as with request-like values.
- Propagate context through DB, cache, queue, and HTTP client calls.
- For every goroutine, make its owner and termination condition clear. Add cancellation when work can outlive its caller or become unnecessary, propagate errors when they matter, and wait during shutdown when correctness requires completion.
- For non-panicking tasks without an error result, use `sync.WaitGroup.Go` on Go 1.25+ or register work before launch with `Add` and defer `Done` on older versions. For related fallible work, consider `errgroup.WithContext`: bound fan-out, observe cancellation, and call `Wait`. Do not reuse the derived context after `Wait`.
- Avoid unbounded goroutine creation; use worker pools or backpressure for fan-out.
- Run the affected tests with `-race` for concurrency changes where supported. Check the selected runtime's available profiles when investigating leaks.

## Security boundaries

- Treat outbound URLs as SSRF boundaries; bound request, response, decompression, and collection sizes.
- Confine user-influenced paths to the intended directory. Use `os.Root` on Go 1.24+ or a reviewed equivalent that handles symlink races.
- Protect cookie-authenticated state-changing endpoints with `http.CrossOriginProtection` (Go 1.25+) or an equivalent reviewed CSRF defense.
- Use Argon2id only for human-chosen passwords. Generate opaque bearer tokens with `crypto/rand` or use a vetted token format, and never log secrets or raw tokens.
- Do not introduce RSA PKCS #1 v1.5 encryption. Use OAEP for RSA encryption, and keep v1.5 decryption only for reviewed legacy protocol compatibility.
- Check the selected crypto API's randomness contract. Use only supported test controls for determinism and keep them isolated from production code.

## JSON and API contracts

- Preserve the repository's JSON encoder and wire behavior. Consider `encoding/json/v2` only if all supported toolchains provide it under the project's build settings. Check the versioned documentation before changing tags or options.
- Use boundary-owned request and response types when the transport contract differs from the internal representation; do not duplicate identical structs merely to avoid JSON tags.
- Treat JSON tags, omitted fields, defaults, unknown-field handling, and time formats as API contract decisions.
- Reject unknown input only when intentional: use `json.Decoder.DisallowUnknownFields` with v1 or `json.RejectUnknownMembers(true)` with v2. Verify duplicate-name, invalid-UTF-8, and field-matching behavior when changing encoders.
- Avoid `map[string]any` for structured payloads unless the schema is genuinely dynamic.

## Testing and verification

- Prefer table-driven tests when a behavior has multiple cases.
- Use `t.Run`, `t.Helper()`, `t.Cleanup()`, and `t.Parallel()` where they improve clarity and speed.
- For timing-sensitive tests, use `testing/synctest` on Go 1.25+ or an injected clock and explicit synchronization. Avoid arbitrary sleeps.
- Use `t.Log` for routine diagnostics. For retained files, `t.ArtifactDir()` and `go test -artifacts` require Go 1.26+. On older toolchains, use the project's artifact workflow.
- Add integration tests with real dependencies when mocks would hide important behavior.
- Use fuzz tests, benchmarks, or golden tests when the problem shape justifies them.
- For performance work, use `for b.Loop()` on Go 1.24+ or a `b.N` loop on older versions. Compare repeated samples and allocations with representative inputs.
- For packaging, startup, migration, or deployment changes, exercise the affected path with the shipped binary, server, or a program that imports the library.
- Run `go test ./...` and `go vet ./...` for module-wide changes or when required by the repository.
- Preserve tool pins. For new tooling on Go 1.24+, consider `tool` directives in `go.mod` and `go tool <name>`.
- Use `go fix` modernizers only as a deliberate change. Review the diff, rerun tests, and keep optional modernization out of unrelated work.
- Treat a `go` directive generated by `go mod init` as a tool default, not an intentionally selected support floor. Decide compatibility explicitly.
- Run `go mod tidy` with the repository-selected toolchain when the import graph changes, then inspect `go.mod` and `go.sum` for incidental directive or dependency changes.
- Run `govulncheck ./...` in the repository's regular CI or release security workflow and after dependency or toolchain changes.

## Guardrails

- Do not let transport concerns dictate domain policy.
- Do not start background goroutines without ownership and shutdown.
- Do not widen package scope when a smaller focused change will solve the problem.

## Primary references

- Go release history and support policy: `https://go.dev/doc/devel/release`
- Release notes for the selected Go line: substitute `N` in `https://go.dev/doc/go1.N`
- Go toolchain selection: `https://go.dev/doc/toolchain`
- Go modules reference: `https://go.dev/ref/mod`
- Go standard library: `https://pkg.go.dev/std`

## Reporting

Summarize the result and the checks you ran. Mention compatibility limits,
trade-offs, or unverified behavior when they affect the user.
