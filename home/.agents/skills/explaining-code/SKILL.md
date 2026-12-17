---
name: explaining-code
description: >
  Explain how existing code or a system works, or what a diff, commit or pull
  request changes. Use for walkthroughs and questions about behavior. Skip
  routine completion summaries, defect reviews and new design decisions.
---

# Explaining code

Lead with the behavior the user asked about. Anchor the explanation in an
actual entry point, input or caller. Name the functions and files that let
the reader verify it. Define unfamiliar terms where they first matter.

## Follow one path

Trace the input to the decision that changes it and the result the caller
observes. Explain who owns state and where control passes to another task,
process or component. Include a failure path when it changes the answer.
Distinguish source evidence from assumptions about runtime configuration.

For a change, compare the same input before and after. State what moved,
why it matters and which behavior remains relevant to callers. Don't infer
intent from the diff when several explanations fit.

## Choose a view only if it helps

One sentence often explains a renamed field or a changed default. Use a
focused diff for exact syntax. For nested calls, use a short call tree;
for a decision with several branches, use pseudocode. For UI or package
ownership, show only the components that own or consume the relevant data.

When a reader would otherwise need to reconstruct two paths mentally, align
them in plain text:

```text
Before: submit → send email → return result
After:  submit → queue job  → return job ID
                 worker picks up job → send email
```

The new return value confirms acceptance. Delivery can still fail after the
caller gets the ID. Explain how callers learn of that failure if the source
establishes it.

Use the `show-me` skill for a requested visual artifact. Keep simple diagrams
readable without special rendering. Label estimates and avoid invented
timings or guarantees. Stop when the reader can answer the original question.
