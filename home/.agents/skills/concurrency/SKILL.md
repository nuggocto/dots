---
name: concurrency
description: >
  Design or diagnose work that overlaps across tasks, threads or processes.
  Use for races, deadlocks, ordering, parallel work partitioning, backpressure,
  cancellation and shutdown. An async function alone does not require this skill.
---

# Concurrency

Identify what must happen in order and what can run independently. Keep the
serial path when overlapping work has no concrete benefit. Check the selected
language and runtime for synchronization and cancellation guarantees.

## Establish ownership

- For each shared value, name the writer, readers, protected invariant and
  event that makes a completed write visible. Protect the whole decision:
  individually safe lookup and insert calls can still admit two owners.
- Prefer independent partitions with a join, immutable snapshots, or a single
  owner when those fit. For shared mutation, choose a lock covering the
  invariant. Use atomics only with a clear ordering and lifetime argument.
- Give each task a parent or explicit supervisor. Decide who observes errors,
  releases resources and waits for completion. Keep borrowed inputs alive
  until the last worker has finished with them.

## Check progress and limits

1. List waits for locks, queue space, permits, I/O and other tasks. Identify
   the operation that unblocks each wait, including during failure. Trace a
   cycle before diagnosing deadlock.
2. Keep lock order consistent. Avoid calling unknown code or waiting on I/O
   while holding a lock. If work runs outside the lock, recheck any state
   that might have changed before committing its result.
3. Bound admission as well as running work. A semaphore inside a task can
   still leave an unbounded number of tasks waiting. Size queues in bytes
   where job sizes vary. Decide whether overload blocks, rejects or drops.
4. For parallel CPU work, partition writes, account for uneven job sizes,
   and preserve any required output order. Compare against serial execution
   before claiming a speedup.

## Exercise a difficult schedule

Suppose a producer waits on a full queue when the last consumer exits after
an error. A supervisor that joins the producer before waking it can hang.
Arrange for the consumer error to stop admission and unblock the sender.
Define who handles each accepted but unfinished job.

Use barriers, controlled clocks or test hooks to force that ordering. Test
normal completion, failure and cancellation at the relevant handoff. Bound
the test duration so a hang fails clearly. Check for lost or duplicated work,
leaked tasks and unreleased permits. A timeout on the caller does not prove
the underlying work stopped. Use race detection where supported; a clean
run covers only the schedules it exercised.
