---
name: architecture
description: >
  Design or evaluate system boundaries, module responsibilities, dependency
  direction, state ownership, and migrations that span components. Use for
  structural decisions with real trade-offs. For a walkthrough of existing
  code use explaining-code; for a single interface use api-design.
---

# Architecture

Start with a concrete operation the design must support. Identify the decision
that is expensive to reverse, who depends on it, and which constraints are
known. Label assumptions that could change the choice.

## Trace the current design

Follow one operation from its entry point to its lasting effect. At each
boundary, identify the caller, the owner of the data, the rule being enforced,
and what the caller sees on failure. Distinguish a source dependency from a
runtime call or a separate process.

For a new system, start with the smallest version of that path. Add a boundary
when it gives a named owner responsibility for a decision, isolates a failure,
or lets two parts evolve independently for a concrete reason.

## Test the decision

Compare the simplest viable option, including keeping the current design,
with the strongest alternative. Use the constraints that actually differ:

| Decision | Question that can change the answer |
| --- | --- |
| Module or separate service | Is independent scaling, isolation or release worth another failure mode and operational owner? |
| Direct call or queued work | Must the caller know the result now? Who records acceptance, retries, deduplicates and handles exhaustion? |
| Shared or copied state | Who can write it? How stale may a copy be, and how is it rebuilt? |
| Shared library or local code | Do consumers rely on one rule, or will they need to change independently? |

Trace a partial failure through the proposed design. For example, if saving
an order succeeds and sending a notification fails, decide whether the order
remains valid. If the notification is required, identify a durable record of
pending delivery and a way to retry without duplicate effects.

## Deliver the decision

- State the recommended design, the constraint that decides it, the cost it
  introduces and what would justify revisiting it. Use a small diagram only
  when it clarifies ownership or ordering.
- For a migration, identify the first independently useful step, compatibility
  during overlap, the switch point, rollback limits and when old code can go.
- For implementation work, verify a complete path and its most important
  failure case before expanding the design. Keep proposals in the answer
  unless the user or project asks for a decision record.
