---
name: python
description: >
  Write, debug or review Python scripts, .py and .pyi files, packages,
  services, CLIs, async programs and Python project configuration. Use
  the script workflow for small standalone utilities.
license: MIT
metadata:
  author: opencode
  version: "1.4.0"
---

# Python

## Scripts and local fixes

For a standalone utility, identify its interpreter, inputs, outputs and side
effects. Start with a function and the standard library when they suffice.
Keep normal output separate from diagnostics and signal failure with a nonzero
exit status. Use explicit encodings and close resources on failure.

Run a representative case and the most likely failure using disposable input
when the script writes files. Check paths with spaces, missing input or empty
data when relevant. Avoid adding packaging, dependencies or project tooling
for a one-off script. Stop here unless the task needs a section below.

For a small fix in a package, start with the affected caller and tests. Follow
the repository's interpreter, frameworks and checks. Expand for public APIs,
untrusted input, concurrent work, packaging or runtime changes.

## Project compatibility

For FastAPI-specific work, use the `fastapi` skill. For new projects, prefer
uv, Ruff, ty and pytest. Read [Astral tooling](references/astral-tooling.md)
for tool setup or migrations.

Resolve the supported Python range and the interpreter that actually runs from `[project].requires-python`, lockfiles, `.python-version`, CI, containers, and deployment configuration. `requires-python` is a compatibility contract, not a runtime pin.

For new applications, check [Python releases](https://www.python.org/downloads/) and choose the latest stable patch supported by dependencies and deployment. Preserve existing pins unless upgrading. Check syntax and APIs against the oldest supported interpreter, including code imported before a version check. For runtime upgrades, read [references/runtime-upgrades.md](references/runtime-upgrades.md).

## Workflow

1. Identify the artifact and constraints: application or library, supported Python versions and implementations, entrypoint, trust boundaries, external I/O, concurrency model, latency and memory budgets, and deployment model.
2. Start with `pyproject.toml`, lockfiles, environment/toolchain files, entrypoints, implementation, tests, generated-code inputs, and CI. Follow imports, callers, protocols, plugin entry points, and deployment configuration until behavior and compatibility contracts are understood.
3. Confirm the interpreter used by repository commands; do not assume `python` or `python3` resolves correctly. Use the repository's interpreter manager and runner: `uv run` for uv projects, and uv for new projects.
4. Preserve established package and framework choices unless they are unsafe, broken, or clearly block the request. Keep existing environment, formatter, linter, and type-checker tooling during maintenance; a scoped code fix does not authorize a tooling migration.
5. Before editing generated code, identify its source and pinned generator, modify the input or template, and review regenerated output for unrelated churn.
6. Make the smallest change that keeps API, ownership, cleanup, exception, cancellation, and compatibility behavior explicit.
7. Run focused tests and the configured checks for touched code. Expand for compatibility changes, affected integrations, or required project checks.

## Default posture

- Prefer simple functions, plain data, and cohesive modules over speculative class hierarchies, decorators, metaclasses, and dynamic dispatch.
- Prefer explicit dependencies and data flow over ambient mutable globals, import-time side effects, monkeypatching, or service locators.
- Use standard-library facilities when they fit, but do not reimplement a mature dependency whose maintenance and security value clearly exceeds its cost.
- Keep work, memory growth, retries, queues, recursion, concurrency, input sizes, and timeouts bounded.
- Preserve public behavior unless the user requests a breaking change. Treat argument names, accepted values, return types, exceptions, side effects, and cancellation as API.
- Measure representative behavior before introducing caches, native extensions, process pools, or implementation-specific tricks.

## Names, modules, and APIs

- Follow PEP 8 and repository style: `snake_case` functions and variables, `PascalCase` classes, and `UPPER_CASE` constants.
- Prefix implementation details with `_`; use `__all__` when exports require deliberate control. Keep `__init__.py` lightweight and avoid eager import graphs.
- Prefer module-level imports. Explicit `lazy import` syntax requires Python 3.15+. On older interpreters, a local import can defer an expensive or optional dependency. Test first use and missing dependencies. Avoid wildcard imports and production `sys.path` mutation.
- Avoid network I/O, process creation, event-loop creation, logging configuration, and expensive mutable initialization at import time.
- Use keyword-only parameters for optional behavior likely to evolve and positional-only parameters when names should not become compatibility contracts.
- Use properties only for cheap attribute-like behavior; do not hide I/O, blocking work, or surprising mutation behind attribute access.
- Do not expose mutable internal state unless caller mutation is an explicit contract. Copy caller-owned mutable input when isolation is promised.
- Treat dataclass equality, ordering, hashing, mutability, pattern matching, and generated constructor signatures as API choices, not automatic defaults.

## Typing

- Type annotations are static metadata by default, not runtime validation. Validate external data independently at trust boundaries.
- Annotate public APIs, interfaces, callbacks, serialization boundaries, and non-obvious internal values. Let obvious local variables be inferred.
- Prefer `object` when any value is accepted but must be narrowed before use. Use `Any` only for a deliberate escape from checking or behavior the type system cannot reasonably express.
- Prefer abstract input types such as `Iterable`, `Sequence`, and `Mapping`; return concrete collections when the API promises them. Accept `Mapping` rather than checking `isinstance(x, dict)` so `frozendict` and other mappings work.
- Use small `Protocol` interfaces for structural behavior. Do not require inheritance solely to satisfy typing.
- Avoid broad union returns that force callers to rediscover state; prefer distinct operations, tagged results, or stable result objects when practical.
- Keep every `cast`, `# type: ignore`, and checker suppression narrow and justified. Include diagnostic codes where supported and detect unused suppressions.
- Use typing syntax supported by the minimum declared Python. Use `typing_extensions` for maintained backports instead of silently raising the runtime floor.
- Published annotations are library API. Test complex typing contracts and preserve their compatibility deliberately.
- Annotation evaluation depends on the interpreter and future imports. Use `annotationlib.get_annotations()` on Python 3.14+ when appropriate. Check serializers and other runtime consumers before changing evaluation.

## Exceptions and assertions

- Derive application exceptions from `Exception`, not `BaseException`. Avoid multiple inheritance from built-in exception classes.
- Catch the narrowest exception that can be handled correctly and keep the protected `try` block small.
- Avoid bare `except`; when top-level cleanup must catch termination exceptions, clean up and immediately re-raise unless the process boundary deliberately reports them.
- For new APIs, normally raise `TypeError` for unsupported argument types and `ValueError` for invalid values of accepted types. Preserve established public and protocol-specific exception contracts.
- Translate lower-level exceptions only when the abstraction benefits. Preserve causality with `raise DomainError(...) from exc`; suppress context only when it is deliberately irrelevant.
- Do not log and re-raise the same exception at every layer. Report it once where enough context exists to handle or terminate the operation.
- Use `assert` only for programmer-error invariants. Optimized execution can remove assertions, so never use them for validation, authorization, required side effects, or recoverable failure.
- On Python 3.11+, account for `ExceptionGroup` and `except*` when concurrent operations can fail together. Do not leave a `finally` block via `return`, `break`, or `continue`: this can suppress exceptions or override returns.

## Resources and mutability

- Manage files, sockets, locks, transactions, temporary resources, executors, and clients with `with` or `async with`; use `try/finally` when no context manager exists.
- Use `ExitStack` or `AsyncExitStack` for dynamic resource sets and `contextlib.aclosing()` when an async generator may exit early.
- Make cleanup deterministic. Do not rely on reference counting, `__del__`, garbage collection, or interpreter shutdown.
- Specify `encoding=` at persistence and protocol boundaries. Defaults vary by interpreter, UTF-8 mode, and locale.
- Never use mutable function defaults for per-call state. Use `None` or a private sentinel and construct the value inside the function.
- Use `dataclasses.field(default_factory=...)` for mutable dataclass fields.
- Do not make mutable objects hashable unless equality and hash remain stable for their full membership in hashed collections.
- Prefer immutable configuration, identifiers, cache keys, and cross-task messages when that simplifies ownership. The built-in `frozendict` requires Python 3.15+ and is hashable only when its contents are hashable.

## Asyncio and task ownership

- Use `asyncio.run()` or `asyncio.Runner` (3.11+) at application boundaries. Use `get_running_loop()` inside coroutines and callbacks. Do not start a nested event loop in a library.
- Use `asyncio.TaskGroup` on Python 3.11+ for related work. `TaskGroup.cancel()` requires Python 3.15+. On 3.11–3.14, retain child task handles and cancel unfinished children when stopping early; let the group await cleanup. On older versions, follow the project's task ownership and shutdown pattern.
- Every created task needs an owner that retains it, observes exceptions, handles cancellation, and shuts it down. Do not create untracked fire-and-forget tasks.
- Treat cancellation as normal control flow. Put cleanup in `finally`; if catching `CancelledError`, perform bounded cleanup and normally re-raise. Do not swallow cancellation or use `uncancel()` casually.
- Use deadlines and timeouts around external I/O. Understand where timeout exceptions are raised and which operation remains alive after cancellation.
- Use `asyncio.shield()` rarely and only with explicit task ownership; shielding one cancellation path does not make work immortal.
- Never block the event-loop thread with synchronous I/O, CPU-heavy work, sleeps, lock waits, or blocking log handlers. Use an appropriate thread, process, job worker, or async implementation.
- Cancelling an await of thread or process work does not reliably stop code already running. Design cooperative stop behavior or isolate killable work.
- Apply backpressure with bounded queues, semaphores, connection limits, and bounded executor submission.
- Most asyncio objects are not thread-safe. Cross into an event loop with its documented thread-safe APIs.

## Threads, processes, and runtimes

- Do not treat the GIL as synchronization. Shared mutable state needs explicit locks, immutable transfer, or single-owner discipline on every Python build.
- Use threads primarily for overlapping blocking I/O or native code that releases the GIL. Use processes for isolation, killability, or CPU parallelism when their serialization and startup costs fit.
- Guard multiprocessing entrypoints with `if __name__ == "__main__":`; keep worker callables and arguments importable and picklable for `spawn` and `forkserver`.
- Do not assume `fork` is the default or safe. Follow the selected Python version and platform, let library callers supply a multiprocessing context, and document required start methods.
- Never deserialize untrusted process, queue, pipe, cache, or interpreter messages that use pickle.
- For free-threaded builds, check native dependencies and GIL state after imports. See [runtime checks](references/runtime-upgrades.md#upgrade-review). Subinterpreters are not security boundaries. Verify serialization, isolation, and shutdown before using interpreter pools.

## Security boundaries

- Validate external type, format, length, count, recursion, decompression, timeout, and memory limits before expensive work.
- Never use `eval`, `exec`, unsafe dynamic imports, templates, or object deserialization on untrusted input. Python is not a security sandbox; `ast.literal_eval()` still permits denial-of-service inputs.
- Never unpickle untrusted or tamperable data, including through `shelve`, multiprocessing, caches, or socket logging.
- Use `subprocess.run()` with an argument sequence, `shell=False`, a timeout, and `check=True` where failure matters. Do not concatenate untrusted text into shell commands.
- Parameterize database queries. Treat outbound URLs and redirects as SSRF boundaries, paths and archives as traversal boundaries, and uploads as hostile content.
- Use `secrets`, not `random`, for tokens. Use maintained password-hashing and cryptographic libraries rather than designing algorithms.
- Use secure `tempfile` creation APIs; never use `tempfile.mktemp()`.
- Treat Python's remote-debugging and process-attach interfaces, including the sampling profiler's attach mode, as code execution or memory disclosure. Hardened deployments should control access and, when the threat model requires it, disable remote debugging through the runtime's command-line, environment, or build option.
- Do not log secrets, credentials, authorization headers, session identifiers, tokens, or unnecessary personal data.
- Pin deployment dependencies through a reviewed lock, use immutable artifacts or hashes where supported, scan advisories, and apply least privilege. Scanners do not replace threat modeling.

## Packaging and tools

Preserve the project's package manager, lockfiles, and checks. For distribution metadata, dependency changes, builds, or publishing, read [references/packaging.md](references/packaging.md).

## Logging and observability

- Create module loggers with `logging.getLogger(__name__)`. Applications configure handlers and root levels once at startup; libraries do not call `basicConfig()` or attach operational handlers.
- Use deferred logging formatting rather than eager string construction for potentially disabled or expensive messages.
- Use `logger.exception()` only while handling an exception. Include actionable structured context without duplicate tracebacks or secrets.
- Use stable fields for operation, request/trace ID, outcome, duration, retry count, and resource identifiers. Use `contextvars` for context propagation where appropriate.
- Do not create loggers from unbounded request, tenant, or connection identifiers.
- Keep file/network logging and telemetry export off event-loop and latency-critical paths; centralize multi-process file output.

## Testing and verification

- Test changed behavior and the failure paths that matter, such as invalid input, cleanup after partial failure, or cancellation.
- Keep tests deterministic by controlling clocks, randomness, timezone, locale, environment, network, filesystem, and concurrency. Do not synchronize with arbitrary sleeps.
- Prefer real collaborators, focused fakes, and integration tests over deep mock graphs. Patch where a name is looked up and use `autospec` or `spec_set` when mocking.
- For resource or async changes, assert cleanup and use resource warnings or asyncio debug mode when useful.
- For broad input spaces, consider property tests or bounded fuzzing. Keep minimized failures as regression cases.
- For compatibility changes, exercise the affected ends of the supported range and relevant platforms or extras. For packaging, startup, or deployment changes, check the installed artifact.

## Performance

Measure a representative workload before and after the change. For profiling, benchmarking, and runtime comparisons, read [references/runtime-upgrades.md](references/runtime-upgrades.md#performance).

## Guardrails

- Do not add dynamic behavior where ordinary functions, types, and explicit registration solve the problem.
- Do not hide blocking work, I/O, mutation, or process creation behind innocent-looking APIs.
- Do not rely on assertions, type hints, or linters as runtime validation.
- Do not leave tasks, threads, processes, executors, or clients without owners and shutdown behavior.
- Do not introduce overlapping environment, formatter, linter, or type-checker tooling, or migrate the existing stack as incidental cleanup.
- Do not broaden a refactor when a targeted change preserves behavior more safely.

## Primary references

- Python releases: `https://www.python.org/downloads/`
- Versioned Python documentation: substitute the selected `X.Y` in `https://docs.python.org/X.Y/`
- Python packaging specifications: `https://packaging.python.org/specifications/`

## Reporting

Summarize the result and the checks you ran. Mention compatibility limits,
trade-offs, or unverified behavior when they affect the user.
