---
name: fastapi
description: >
  Use for FastAPI applications and their routers, dependencies, lifespan,
  Pydantic contracts, ASGI middleware, streaming, tests, and deployment.
  Standalone Pydantic, Starlette, Uvicorn, or other ASGI work does not
  require this skill.
license: MIT
metadata:
  author: opencode
  version: "1.3.0"
---

# FastAPI

Start with the affected route, its dependencies, and the behavior callers
expect. Follow the request through validation, authorization, the application
operation, response serialization, and cleanup as far as the change requires.
Preserve the project's architecture, tools, and deployment choices.

## Compatibility

Read `pyproject.toml`, the lockfile, installed package metadata, and CI to
identify the supported Python range and actual FastAPI, Starlette, Pydantic,
HTTP client, and ASGI server versions. Check features against the oldest
supported combination. Keep existing pins unless the task calls for an upgrade.

For new services, check [FastAPI package metadata](https://pypi.org/project/fastapi/)
and choose the latest stable combination supported by the deployment platform.
FastAPI dropped Python 3.10 in 0.162.6, raising its minimum to Python 3.11.
Check the selected release and dependencies for any higher requirements.
Resolve and lock the stack together rather than independently forcing transitive
versions. For upgrades, review the intervening [release notes](https://fastapi.tiangolo.com/release-notes/)
and test affected behavior on the target stack.

## Structure and routing

- Group related routes in `APIRouter` modules. Keep prefixes, tags, shared
  dependencies, and error responses close to the routes they govern.
- Let handlers translate HTTP input, call the application operation, and
  map its result. Keep business policy independent of transport types where
  practical. Use an app factory when tests need isolated configuration or state.
- For nested routers, check the routes exposed by the assembled application.
  For programmatic inspection, `iter_route_contexts()` is available from
  FastAPI 0.137.2. Do not assume a flat `router.routes` list.
- Change generator inputs first, then regenerate clients or schemas with the
  project's pinned tools. Review the diff for unintended contract changes.

## Dependencies and resource lifetimes

Choose the shortest lifetime that covers the last use of a resource. Acquire
resources explicitly rather than opening connections or loading models on import.

| Lifetime | When to use it |
| --- | --- |
| Function | FastAPI 0.121.0+ supports `Depends(provider, scope="function")` for cleanup after the handler and before sending the response. Do not close a resource the stream still needs. |
| Request | The default for `yield` dependencies. FastAPI 0.118.0 restored cleanup after sending the response. Check teardown timing on older versions, especially for streams. |
| Lifespan | FastAPI 0.166.0+ supports `Depends(provider, scope="lifespan")` for a shared client, pool, or model initialized once per application lifespan in each worker. |

- Keep a working `FastAPI(lifespan=...)` handler where appropriate. It also
  works on versions predating lifespan dependencies. With a lifespan handler,
  legacy startup/shutdown event handlers are skipped. Test mounted apps explicitly.
- Finish required setup before `yield`. Fail startup if a required resource
  is unavailable. Release acquired resources in reverse order, including on
  partial initialization failure. Bound shutdown time.
- Lifespan dependencies may depend only on other lifespan dependencies.
  A request-scoped generator cannot depend on a function-scoped resource
  it needs for cleanup. Keep user identity and request sessions out of shared state.
- Prefer `Annotated[T, Depends(provider)]` for injected values. FastAPI
  0.167.0+ also accepts annotated dependency aliases in `dependencies=[...]`
  when the caller does not need the result. On older versions, use
  `Depends(provider)` entries in that list.
- FastAPI 0.168.0+ can enter providers decorated with `@contextmanager` or
  `@asynccontextmanager` when passed directly to `Depends`. For compatibility,
  use a plain generator dependency that enters the context and yields its value.
- Request dependencies normally reuse a cached result. Use `use_cache=False`
  only for a deliberate fresh evaluation. Keep cleanup in `finally` and
  re-raise caught exceptions unless intentionally translating them.

See [lifespan dependencies](https://fastapi.tiangolo.com/advanced/lifespan/)
and [yield dependency scopes](https://fastapi.tiangolo.com/tutorial/dependencies/dependencies-with-yield/).

## Concurrency and background work

- Use `async def` for nonblocking operations. FastAPI offloads synchronous
  handlers and dependencies, but a synchronous helper called directly inside
  an async handler still runs on the event loop.
- Keep blocking drivers, file I/O, password hashing, and CPU-heavy work off
  the loop. Choose a synchronous handler, bounded thread offload, process,
  or worker according to the work. Cancelling an await may leave a thread running.
- Bound downstream calls, concurrency, retries, and pool waits. Account for
  shared thread capacity across synchronous endpoints, dependencies, uploads,
  file responses, and background tasks.
- Use `BackgroundTasks` for short, best-effort work. Tasks run in order after
  the response; a failure can prevent later tasks from running. Pass identifiers
  and open task-owned resources. For durable jobs, use a queue and, when needed,
  a transactional outbox. Confirm durable acceptance before reporting success.

## Validation and HTTP contracts

- Define separate input, update, and public output models when their fields or
  permissions differ. `response_model` takes precedence over the return annotation.
  A returned `Response` bypasses model filtering and validation. Check exactly
  which fields reach the client, including subclass fields.
- With Pydantic v2, `str | None` permits null but does not supply a default.
  Test omitted fields separately from explicit nulls. For PATCH, use
  `model_fields_set` or `model_dump(exclude_unset=True)` to preserve intentional
  nulls. `model_copy(update=...)` skips validation; validate merged data when
  cross-field rules matter.
- Decide whether to coerce values and accept extra fields. Headers, query
  parameters, and forms start as strings. Check `extra="forbid"` against
  fields supplied to other dependencies in the same location.
- On FastAPI 0.148.0+, omitted parameter defaults normally skip validation.
  Use `validate_default=True` where required and supported. Test the actual
  route when changing defaults, aliases, forms, or unions.
- Prefer Pydantic v2 `model_validate`, `model_dump`, `field_validator`, and
  `model_validator` on v2 projects. Keep validators deterministic and free of
  I/O. Use `json_schema_extra` for schema extensions. Reserve `model_construct()`
  for trusted, already validated data.
- FastAPI 0.132.0+ checks JSON `Content-Type` by default. Keep strict checks
  enabled. Test legacy clients and requests with missing or wrong media types
  before considering an exception.
- Raise `HTTPException` for expected HTTP failures. Map domain errors centrally.
  Preserve the service's error envelope and stable machine-readable codes.
  Return a generic 500 for unexpected failures. Keep credentials, raw bodies,
  validation inputs, and internal exceptions out of responses and routine logs.
- Treat OpenAPI as a public contract. Preserve operation IDs, status codes,
  media types, schema distinctions, and auth declarations. `responses={...}`
  documents alternatives without enforcing them. Changing `app.openapi_version`
  alone does not convert the schema.

## Task-specific references

Read the relevant guide when a change touches these areas:

- [Authentication and settings](references/authentication.md): identity,
  authorization, credentials, secrets, and browser protections.
- [Persistence](references/persistence.md): sessions, transactions, SQLModel,
  SQLAlchemy, migrations, and database checks.
- [Request limits and streaming](references/streaming.md): body and form
  limits, uploads, JSONL, SSE, WebSockets, and cancellation.
- [Deployment](references/deployment.md): middleware, proxies, workers,
  shutdown, and telemetry.

## Verification

Start with the affected endpoint and the failure case most likely to regress.
Check the observable result, including status, headers, body, and relevant
side effects. Reuse existing fixtures and the project's required checks.

- For lifespan changes, install dependency overrides **before** entering
  `with TestClient(app) as client`. Check startup, reuse across requests,
  and cleanup on exit. Restore prior overrides in `finally` or fixture teardown.
- For async tests, follow the project's AnyIO/pytest setup. HTTPX's ASGI
  transport does not run lifespan automatically; manage it explicitly when needed.
- For changed contracts, compare the affected OpenAPI operations and test
  the actual response. Match validation errors by type and location rather
  than exact English wording. Configure the test transport to return a 500
  when testing the error response rather than exception propagation.
- Expand to integrations, platform checks, or release builds only when the
  change crosses those boundaries or the project requires them.

Report the behavior changed, checks run, and any material compatibility or
verification gaps.
