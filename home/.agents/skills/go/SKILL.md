---
name: go
description: >
  Write, debug or review Go code, .go files, Go modules and workspaces.
  Use for Go package design, error contracts, goroutine lifetimes, tests,
  profiling and toolchain changes.
license: MIT
metadata:
  author: opencode
  version: "2.6.0"
---

# Go

For a local fix, start with the affected package, callers and tests. Check
the module's minimum Go version. Expand to the wider workflow for changes to
public contracts, build settings or behavior across packages.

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
- Pass dependencies explicitly. Let applications choose logging policy.
- Prefer simple package layouts over layered ceremony.
- Do not add abstractions, frameworks, or concurrency machinery before they are needed.

For backend services that need HTTP, persistence, migrations, structured
logging, startup or shutdown guidance, read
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
- Check new language features and standard-library calls against the oldest
  supported toolchain. See [toolchain upgrades](references/toolchain-upgrades.md)
  when changing the version or adopting newer syntax.

## Interfaces, packages, and dependency flow

- Interfaces generally belong where they are consumed. A provider package may own one when the interface itself is a deliberate public contract rather than a wrapper around one implementation.
- Keep interfaces small and behavior-focused.
- Define a small interface in the consuming package when callers need substitutability or a genuine narrow seam; a test alone does not justify a broad interface.
- Make dependencies explicit through parameters or fields. Use constructors when they establish invariants or wire required long-lived dependencies, while preserving useful zero values where practical.
- Keep packages cohesive; split god packages before adding more helpers to them.

## Errors and observability

- Never ignore errors without explicit justification.
- Wrap with `%w` when callers should inspect the underlying error. Otherwise
  translate it to a package-owned error or add text with `%v`. Test the
  documented `errors.Is` and `errors.As` behavior, including pointer versus
  value targets.
- Return failures to the caller that can handle them. Log once at the handling
  boundary. Keep command output separate from diagnostics.

## Context and concurrency

- In newly designed APIs that accept `context.Context`, make it the first parameter and name it `ctx`. Preserve required interface, callback, generated, or compatibility-constrained signatures.
- Do not store contexts in structs in new APIs. A documented exception may be justified when preserving API compatibility, as with request-like values.
- Propagate context through DB, cache, queue, and HTTP client calls.
- For every goroutine, make its owner and termination condition clear. Add cancellation when work can outlive its caller or become unnecessary, propagate errors when they matter, and wait during shutdown when correctness requires completion.
- Register work before launch and wait for completion. For related fallible
  tasks, propagate the first failure and define what happens to sibling work.
  See [version-sensitive choices](references/toolchain-upgrades.md#version-sensitive-choices).
- Avoid unbounded goroutine creation; use worker pools or backpressure for fan-out.
- Run the affected tests with `-race` for concurrency changes where supported. Check the selected runtime's available profiles when investigating leaks.

## Diagnose slow or stuck work

- For a suspected leak, compare goroutine stacks at idle, under load and
  after draining. Group repeated stacks by wait location. Find the sender,
  receiver or owner that should release them and exercise early cancellation.
- For high latency, compare CPU samples with blocking and mutex profiles.
  Check which goroutine holds a contested lock and what it does in that
  interval. Use a short execution trace when scheduling order matters.
- For memory growth, compare live heap after equivalent cleanup with total
  allocation volume. Use a representative benchmark to confirm the change
  in allocations per operation. Keep profiling local and bounded.

## Security boundaries

- Treat outbound URLs as SSRF boundaries; bound request, response, decompression, and collection sizes.
- Confine user-influenced paths to the intended directory. Use `os.Root` on Go 1.24+ or a reviewed equivalent that handles symlink races.
- Use `crypto/rand` for unpredictable secrets. Never log secrets or raw tokens.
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
- For timing-sensitive tests, control time and synchronize on events instead
  of sleeping. Use the project's supported testing and artifact APIs.
- Add integration tests with real dependencies when mocks would hide important behavior.
- Use fuzz tests, benchmarks, or golden tests when the problem shape justifies them.
- For performance work, compare repeated samples and allocations with representative inputs.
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
