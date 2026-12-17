---
name: debugging
description: >
  Diagnose unexpected behavior, failing tests or builds, crashes, hangs,
  intermittent faults, and regressions. Use when the cause is uncertain or
  a proposed fix needs proof. Skip routine edits with a known cause.
---

# Debugging

Find the first point where the program stops doing what its caller expects.
If the user asked for a diagnosis, report it. If they asked for a fix, carry
the investigation through the change and verification.

## Reproduce the failure

1. Capture the smallest useful symptom: expected result, actual result,
   input, command, revision, and relevant environment. Get the expectation
   from the contract, a caller, a known-good run, or the user.
2. Run the failing case as close to the original conditions as practical.
   Preserve the first failure before clearing caches, restarting processes,
   regenerating files, or changing dependencies. Keep secrets out of logs.
3. Reduce the case while it still fails for the same reason. Keep a nearby
   passing case as a control. For intermittent failures, record the seed,
   event order and failures per attempt within a bounded run.

## Narrow the cause

Trace one failing input through its writers and readers. At a useful boundary,
predict what each plausible cause would produce. Choose the cheapest observation
that distinguishes them. Change one condition at a time.

| Symptom | Useful first comparison |
| --- | --- |
| Works locally, fails in CI | Compare the actual executable, inputs, working directory, versions and enabled options. |
| Wrong value | Check the value before storage, after retrieval, and after conversion. Trace back from the first mismatch. |
| Hang | Capture what each task waits for and who can satisfy the wait before restarting. |
| Crash | Match the trace to the binary. Look for an earlier invalid write or expired owner. |
| Regression | Use the same input and check on known-good and bad revisions. Bisect only with a reliable check and isolated workspace. |

For example, if a saved title disappears after reload, compare the write
payload with the next read response. A correct response with a blank screen
points to the client. A missing field in the write payload moves the search
earlier. Neither observation alone proves a storage bug.

## Close the loop

- Fix the broken assumption where the program can enforce it. Avoid hiding
  the symptom with retries, longer sleeps, swallowed errors, or weaker tests.
- Run the original case and the control. For a lasting regression check,
  confirm it distinguishes the broken behavior from the fix. Remove temporary
  instrumentation you added.
- If reproduction is blocked, use the strongest available source evidence.
  Separate observations from hypotheses and name the next decisive check.
  A passing rerun alone does not explain an intermittent failure.
- Report the cause, effect, change and evidence briefly. Include remaining
  uncertainty only when it affects the conclusion.
