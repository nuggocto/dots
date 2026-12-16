# Python runtime upgrades

Read this reference when changing the Python runtime, `requires-python`, CI
matrix, deployment image, annotation behavior, import behavior, multiprocessing
behavior, or free-threaded support.

## Version policy

- Preserve a library's declared support range unless the task includes a
  compatibility change.
- For a new application, choose the latest stable Python release supported by
  its dependencies and deployment platform.
- For each supported Python line, use its latest maintenance or security patch.
  Check release status at `https://www.python.org/downloads/` as well as patch
  numbers, and do not run production on an end-of-life line. Keep library
  compatibility separate from selecting a maintained production runtime.
- Pin the full interpreter version in owned containers, standalone artifacts,
  and `.python-version`. On managed platforms or distribution packages, use the strongest available
  control and record the resolved runtime in build or deployment output.

## Upgrade review

- Read the versioned What's New document and changelog for every skipped minor
  version, including its "Porting to Python X.Y" section.
- Audit syntax, standard-library availability, and event-loop setup against the
  supported versions. Replace event-loop policy usage with `asyncio.Runner` or
  `asyncio.run(..., loop_factory=...)`.
- Check annotation evaluation, direct `__annotations__` access, forward
  references, runtime introspection, and consumers of `from __future__ import
  annotations` when crossing an annotation-semantics change.
- Check text I/O that relied on the locale encoding. Python 3.15 enables
  UTF-8 mode by default. Specify the actual encoding for existing files.
- On Python 3.15+, check import-time side effects before enabling lazy imports globally with
  `-X lazy_imports=all` or `PYTHON_LAZY_IMPORTS`. Code that registers plugins,
  patches modules, or relies on import order can break when imports are
  deferred; scope it with `sys.set_lazy_imports_filter()`.
- Check multiprocessing defaults, picklability, import-time effects,
  `if __name__ == "__main__"` guards, frozen executables, and inherited process
  state when start-method defaults change.
- Treat free-threaded CPython as a separate runtime configuration. Verify the
  GIL state after loading production extensions and test the complete native
  dependency set before claiming support.
- Check `sys.flags.thread_inherit_context` and
  `sys.flags.context_aware_warnings`. They default to true on a free-threaded
  build and false on a GIL-enabled build, which changes context propagation and
  concurrent `warnings.catch_warnings` behavior.
- Measure memory and capacity on the deployed free-threaded build. It typically
  uses more memory because of object-layout, allocator, reclamation, and
  reference-counting differences.
- Run the affected minimum and maximum Python versions, relevant operating
  systems, optional dependencies, typing checks, package builds, and real
  deployment smoke tests.

## Warning policy

- Fail CI on unexpected warnings from project-owned code.
- Filter dependency warnings by category, module, or message. Review and expire
  each ignore rather than suppressing all third-party warnings.
- `assertWarns` and `assertWarnsRegex` let non-matching warnings through. Catch
  or filter them explicitly instead of relying on the assertion to absorb them.
- Use development mode, asyncio debug mode, and resource warnings in focused
  jobs where their overhead and dependency noise are understood.

## Performance

- Measure the shipped service, CLI, or package with production-equivalent data, process topology, and dependency versions.
- Establish a representative workload, baseline, target metric, and correctness check before optimization.
- Improve algorithms, data movement, I/O count, serialization, batching, and cache design before micro-optimizing syntax.
- Measure latency distributions, throughput, memory, startup, and allocation behavior relevant to the deployed workload; separate cold and warm paths. Use `-X importtime` and lazy imports for startup cost.
- Use `timeit` for isolated microbenchmarks and a separate benchmark for performance claims.
- Check the selected interpreter's available sampling profiler and options. Use `cProfile` for call counts and `tracemalloc` for Python allocation growth. Verify native stack unwinding support on the actual build before interpreting system profiles.
- Control interpreter version/build, dependency versions, CPU allocation, dataset, process state, and variance. Re-measure tail latency and memory after each change.
- Avoid CPython-specific tricks unless measurements justify the compatibility cost. Free-threading, multiprocessing, the JIT, and interpreter pools are architecture choices, not automatic speedups.

## Sources

- Active releases: `https://www.python.org/downloads/`
- Versioned docs: substitute `X.Y` in `https://docs.python.org/X.Y/`
- What's New: `https://docs.python.org/X.Y/whatsnew/`
- Warnings filter: `https://docs.python.org/X.Y/library/warnings.html`
- Free-threading HOWTO: `https://docs.python.org/X.Y/howto/free-threading-python.html`
- Packaging specifications: `https://packaging.python.org/specifications/`
