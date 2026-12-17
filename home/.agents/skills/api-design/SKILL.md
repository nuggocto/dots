---
name: api-design
description: >
  Design or change caller-visible contracts for libraries, functions, SDKs,
  HTTP endpoints and RPCs. Use for usability, compatibility, errors, ownership,
  versioning or deprecation decisions. Skip internal changes that preserve
  the contract and routine calls to an existing API.
---

# API design

Write a realistic call and its failure path before choosing the interface.
For an existing API, read actual consumers, examples, generated clients and
contract tests. Identify what callers already rely on.

## Define the contract

- Give the operation a name that exposes its effect. Make units, valid ranges,
  required inputs and defaults clear. Distinguish absent, empty, zero and
  explicit null when they mean different things.
- State what success guarantees. Distinguish accepted work from completed
  work, and partial results from an empty result.
- Give callers a stable way to distinguish failures they can handle differently.
  Preserve diagnostic context internally. Keep secrets out of public errors.
- Decide what happens on cancellation, timeout and retry. A lost reply can
  leave the outcome unknown. Specify how a caller recovers or checks status.

## Match the interface to its callers

For a **library**, document ownership, lifetime, mutation, invalidation,
thread restrictions and cleanup when relevant. Make a borrowed view distinct
from an independent copy. Avoid exposing implementation types that would
force callers to change when an internal dependency changes.

For a **network API**, specify the operation, route or method, authorization
scope, request and response shapes, error codes, size bounds and side effects.
For lists, specify ordering, a tie-breaker, cursor lifetime and the effect of
concurrent writes. For retried writes, define the identity and lifetime of a
duplicate request and what happens if its payload differs.

Example: for a partial profile update, omission can mean "leave unchanged",
`null` can mean "clear", and `false` can mean "disable". Check that the client
encoder, server validator and storage update preserve all three distinctions.

## Evolve and verify

1. Identify supported callers. Check source, binary, wire and behavioral
   compatibility as applicable. A new enum value can break an exhaustive
   consumer even when old values still work.
2. Prefer a compatible change. If a break is necessary, show the old and new
   call, migration order, overlap period and removal condition.
3. Exercise the public entry point like a consumer. Check the normal result,
   one likely misuse and the relevant failure or retry. For mixed versions,
   test the supported old/new pairs. Compare generated contracts with actual
   behavior and update examples that callers copy.
