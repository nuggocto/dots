---
name: simplicity
description: >
  Simplify existing code or a proposed implementation when the user asks to
  reduce complexity, remove overengineering, or choose between designs with
  different maintenance costs. Skip routine fixes and cosmetic shortening.
---

# Simplicity

Name the behavior to preserve and the part that makes it hard to change.
Use one real caller to judge whether the result is easier to follow.

## Find the unnecessary work

- Trace the common case and one failure. Mark each place that changes state,
  makes a decision, translates data or owns cleanup. Question layers that
  only forward arguments, but check whether they enforce a public contract.
- Look for values that can disagree. Derive a value from the authoritative
  state when the cost is acceptable. For invalid combinations of flags,
  consider a single state with explicit transitions.
- Check who uses each option and extension point. Search configuration,
  generated callers, external consumers and documented interfaces before
  treating apparently unused behavior as dead.
- Separate complexity the problem requires from choices the implementation
  introduced. Keep safeguards, failure handling and compatibility code whose
  removal would change an observable result.

## Choose the smaller design

Start with a deletion, a direct call, a better name or a change in data
representation. Keep an abstraction when it protects an invariant, owns a
resource, isolates an unstable dependency, or captures a shared rule.

Two similar expressions can serve different policies. A shipping deadline and
a login timeout might both add 30 minutes today. Sharing a single constant
would make an unrelated policy change affect both. By contrast, two parsers
that must accept the same identifiers should share the validation rule.

For a proposed dependency, compare the existing facilities with the code the
team would have to own. A maintained parser can be simpler than a small
handwritten one with undocumented edge cases.

## Verify the result

Keep the change local. Compare the same caller before and after, including
ordering, errors, side effects, resource release and relevant cost bounds.
For advice, show the smallest useful change and its trade-off. For an edit,
run the affected checks. Stop when further shortening would hide intent.
