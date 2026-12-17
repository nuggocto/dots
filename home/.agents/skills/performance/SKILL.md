---
name: performance
description: >
  Profile slow code, investigate performance regressions, design benchmarks,
  and verify changes to latency, throughput, CPU, memory, or I/O. Use when
  cost or speed is a task goal, not for incidental efficiency suggestions.
---

# Performance

Start with the operation the user cares about. Define the unit of work,
the metric to improve and the cost that must stay within bounds. A faster
request that silently skips results is a correctness failure.

## Establish a baseline

- Choose representative sizes, data distribution, concurrency and arrival
  pattern. Include a small case if startup or fixed overhead matters.
- Use the shipped build settings. Record the revision, runtime, important
  flags, machine limits and command needed to repeat the comparison.
- Separate cold starts from steady state. Keep setup outside the timed region
  unless setup is part of the operation. Consume and check the output.
- Repeat before editing. If the original version is unavailable, use an
  isolated baseline when practical or describe the missing comparison.
  Bound load and use a local fixture or approved test environment.

## Find the cost

| Observation | Investigate |
| --- | --- |
| High CPU per operation | Sample hot call paths. Check repeated work, algorithm growth, conversions and copies. |
| Long elapsed time, low CPU | Break down queue, lock, scheduler, disk and downstream waits. |
| Memory growth | Compare live bytes after equivalent work and cleanup. Separate retained objects, allocator reserves and allocation churn. |
| Throughput plateaus | Compare useful completions, queue depth, pool waits, contention and throttling as load rises. |
| Slow tail | Trace slow requests separately. Include time waiting for admission, retries, timeouts and failures. |

Use the project's profiler to locate a cost. Measure the final effect without
the profiler. A microbenchmark can explain a hot loop; rerun the enclosing
workload to establish the user-visible effect.

## Compare changes

1. Predict which measured cost should fall. Try removing work before adding
   a cache, another thread, or a more complicated layout.
2. Compare equivalent work with the same inputs and limits. Alternate baseline
   and candidate runs when machine load or temperature drifts.
3. Report sample count, typical values, spread and units for both versions.
   Use percentiles only with enough observations. Include rejected and failed
   work alongside throughput. If variation obscures the difference, say so.
4. Check correctness, peak memory and the other constraints. Prefer the
   simpler implementation when a more complex one has no repeatable benefit.

Example: reducing a 10 ms step to 5 ms in a serial 100 ms request saves
5 ms overall. Report that estimate separately from measured request latency.
If measurement is impossible, give the hypothesis and a reproducible check.
