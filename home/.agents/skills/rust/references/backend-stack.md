# Rust backend stack

Read the relevant sections for stack selection or changes involving Axum, Tokio,
Tower, or SQLx. Resolve exact crate versions and features from `Cargo.toml` and
`Cargo.lock`, then use their versioned docs.

## Opinionated starter options

Use these only for a new backend application when its requirements fit. They are ecosystem choices, not language-wide best practices.

| Area | Default | Notes |
| --- | --- | --- |
| Toolchain | Latest compatible stable Rust | Align CI and local tooling with the project's pin |
| Edition | 2024 for new crates | Uses resolver 3; follow repository MSRV policy |
| HTTP | Axum + Tower | Good default for composable services |
| Async runtime | Tokio | Use one runtime consistently |
| Database | SQLx | Prefer SQL-first access and explicit queries |
| Serialization | `serde` + `serde_json` | Use for API/config DTOs; keep wire contracts explicit |
| Errors | `thiserror` + `anyhow` | Typed errors for reusable boundaries; `anyhow` for executable and application orchestration |
| Logging | `tracing` + `tracing-subscriber` | Structured logs and spans |
| Linting | `rustfmt` + `clippy` | Configure levels in `[workspace.lints]`; mirror CI |
| Validation | `garde` or existing repo choice | Keep validation centralized |
| Secrets | `secrecy` | Reduce accidental secret exposure |
| Password hashing | `argon2` (Argon2id) | If the service stores passwords |
| IDs | `uuid` (UUIDv7) | Prefer one ID strategy per service |
| Date/time | `time` | Use one time crate consistently |
| Integration tests | `testcontainers-rs` | When behavior depends on external services |
| Supply chain | `cargo-deny` | Advisories, licenses, bans, and sources in one check |

If the repository already uses alternatives such as Actix, SeaORM, Diesel, `chrono`, or `cargo-audit`, stay consistent unless the user asks for a migration.

## Architecture options

- In larger services, handlers usually handle transport, application operations coordinate use cases, and adapters isolate persistence. Collapse layers when the indirection adds no clear ownership or testing boundary.
- Let the operation coordinating atomic work own its transaction; this is often an application service but does not require a dedicated service layer.
- Keep policy separate from query and driver plumbing where that separation improves cohesion.
- Keep startup, config, tracing setup, and graceful shutdown in dedicated bootstrap code.
- Keep shared middleware, extractors, pagination, and error envelopes in a small shared layer.

Suggested layout when starting from scratch:

```text
src/
  main.rs
  lib.rs
  startup.rs
  config.rs
  router.rs
  account/                 # organize around domain or capability
  postgres/                # add an adapter module when useful
tests/
migrations/
```

## Service contracts

- Keep response and error envelopes stable. Map internal errors to public
  codes at the boundary. Use `http::StatusCode` constants in application code.
  Record request and trace identifiers without logging secrets.
- Enforce authorization from server-owned identity and resource scope.
  Enable CORS only for required origins, methods and headers. Use Argon2id
  for password hashing and random opaque tokens or a vetted token format.
  Validate the required claims.
- Bound body size, decompression, outbound timeouts and response reads.
  Use parameterized SQL and check repeated queries on hot paths. Before
  schema or performance-sensitive changes, check the database's lock behavior,
  mixed-version compatibility and backfill costs.

## Axum and Tower

- Build one `Router` from feature-oriented route modules. Keep handlers focused
  on extraction, authorization results, one application operation, and response
  mapping.
- Put shared dependencies in a small cloneable application state and attach it
  with `Router::with_state`. Do not turn state into an unstructured service
  locator or hold request-specific values there.
- Use Tower and `tower-http` middleware for cross-cutting HTTP behavior. Layer
  order changes semantics, so test timeout, tracing, request ID, compression,
  body-limit, CORS, and error-mapping interactions.
- Bound request bodies, response reads, concurrency, and handler duration. Map
  middleware errors to stable responses rather than leaking internal failures.
- Serve with `axum::serve` and `with_graceful_shutdown`. Trigger graceful
  shutdown from process signals, stop accepting requests, apply a finite drain
  deadline, and wait for owned background tasks that must finish.

## Tokio

- In `tokio::select!` loops, preserve partial state and check branch fairness
  and shutdown priority. Use `tokio::sync::Mutex` when a guard must span
  `.await` and the lock order allows it.
- Use one runtime and pass cancellation explicitly. A dropped `JoinHandle`
  detaches its task; retain handles for work whose completion or failure matters.
- Prefer bounded channels, semaphores, and task sets. Use `spawn_blocking` only
  for bounded blocking work and account for the fact that started blocking work
  is not reliably abortable.
- For service shutdown, detect the trigger, notify every owned task, close task
  admission, and await completion under a deadline.

## SQLx

- Enable only the selected runtime, database, TLS, migration, and macro features.
  Keep TLS verification enabled across untrusted networks.
- Create one pool during startup, prove connectivity before readiness, size it
  across all replicas, expose saturation metrics, and close it during shutdown.
- Prefer reviewed SQL with `query!`, `query_as!`, or file-backed variants when
  compile-time checking fits. Keep SQLx offline metadata synchronized when CI
  cannot reach a schema database.
- Let the application operation own transactions. Keep them short, avoid remote
  calls while holding locks or connections, and explicitly commit or roll back.
- Run migrations in one deployment-owned step, not independently in every API
  replica. Review lock behavior and use expand-and-contract changes.

## Verification

- Test handlers through the complete router and middleware stack.
- Test SQL against a migrated disposable database, including constraints,
  rollback, pool exhaustion, timeout, and decoder failures.
- Smoke-test startup, readiness, signal handling, request draining, and shutdown
  with the release artifact.

## Sources

- Axum: `https://docs.rs/axum/`
- Tokio: `https://tokio.rs/tokio/`
- Tower: `https://docs.rs/tower/`
- SQLx: `https://docs.rs/sqlx/`
