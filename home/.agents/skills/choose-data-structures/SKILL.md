---
name: choose-data-structures
description: >
  Choose or review core representations, collection types, indexes, queues,
  caches, relationships and memory layouts based on workload and invariants.
  Use when the representation is a design decision or a source of complexity,
  not for routine use of an existing collection.
---

# Choose data structures

Design the data before writing machinery around it. Prefer the simplest
representation that makes common operations, ownership, and invariants obvious.
Treat every container choice as contextual, including arrays of structs.

## Workflow

1. Inspect the existing model. Read the types, schemas, callers, mutations,
   queries, tests, and serialization boundaries. Preserve public and persistent
   contracts unless the requested change includes a migration.
2. Describe the workload before choosing a representation:
   - Expected count, maximum count, growth, and input bounds.
   - Common operations and their frequency, including lookup keys, traversal,
     ordering, insertion, deletion, and partial updates.
   - Relationships and cardinality between records.
   - Ownership, lifetime, mutation, concurrency, and sharing.
   - Persistence, serialization, compatibility, and migration requirements.
3. State the invariants. Include uniqueness, ordering, referential integrity,
   valid state transitions, and any values that must agree. Name one source of
   truth. Give every secondary index or cache an update, invalidation, or rebuild
   rule.
4. Compare the simplest plausible representation with at least one credible
   alternative. Compare correctness, implementation complexity, dominant
   operation costs, memory and locality, mutation, concurrency, serialization,
   and migration cost. Reject alternatives using requirements, not fashion.
5. Choose the least complicated representation that satisfies known bounds and
   operations. Keep callers behind focused operations when exposing the physical
   layout would make later changes expensive.
6. Verify the choice. Test invariants, boundaries, empty and maximum states,
   mutations, and index consistency. Revisit the model when simple behavior
   requires repeated conversions, synchronized collections, or defensive repair
   code.

For a local change, check only the affected operations and invariants. Explain
a rejected alternative when the trade-off affects future callers.

## Simple starting point

Start with an array, slice, or list of cohesive structs when:

- The collection is bounded or modest.
- Iteration, filtering, batching, or serialization is common.
- Records share ownership and lifetime.
- No keyed lookup, sparse update, or relationship traversal dominates.

Keeping related fields together, even in a fairly large struct, often reduces
bookkeeping and preserves one source of truth. Split the representation when
fields have different lifetimes or access frequency, large cold values dominate
memory traffic, ownership differs, or measurements show copying and locality are
a problem.

Add structure only for a real access pattern:

- Add a map, set, or secondary index for repeated keyed membership or lookup.
- Add a queue, deque, heap, or ordered tree when its ordering and update behavior
  matches the required operations.
- Use stable identifiers when references must survive reordering, relocation, or
  persistence. Do not let incidental array positions become durable identity.
- Model graph or many-to-many relationships explicitly when traversal and
  independent updates require them.
- Treat persistent schemas as harder to change than in-memory layouts. Load the
  matching database skill before changing a database model or index.

## Worked comparisons

- **Scanning hot fields.** Suppose a million 128-byte records hold an 8-byte
  position updated every frame. A separate position array packs those values
  into 8 MB instead of spreading them across 128 MB of records. These figures
  describe layout, not measured traffic. Compare frame time and the cost of
  keeping positions aligned during deletion. Keep records together when most
  operations consume the whole record.
- **Lookup versus iteration.** A list of 12 commands scanned once at startup
  needs at most 12 comparisons. A second index adds little. For repeated ID
  lookups in a large ordered list, compare a sorted list with an ID-to-slot
  map. Include index memory and update cost. After a swap removal, test that
  the moved record's ID resolves to its new slot and the old ID is absent.
- **Dense versus sparse IDs.** A direct table with a billion possible IDs
  and 8 bytes per slot needs 8 GB even for a thousand live entries. A sparse
  map trades lookup overhead for storage closer to the live count. If IDs are
  dense and bounded, the same arithmetic can favor direct indexing.

## Warning signs

Question the representation when:

- Several mutable collections must change in lockstep.
- Common operations repeatedly scan, convert, regroup, or rebuild the data.
- Invalid combinations require defensive checks throughout the code.
- Ownership, lifetime, or the source of truth cannot be stated plainly.
- A small behavior change touches many adapters or synchronization paths.
- Callers depend on container details instead of domain operations.

Fix the representation when evidence supports it. Do not use these signs as an
excuse to redesign stable, unrelated code.

## Guardrails

- Do not treat arrays of large structs, hash maps, normalized tables, object
  graphs, or entity-component layouts as universal defaults.
- Do not add an index, cache, denormalized copy, or reverse mapping without
  naming the operation that pays for its synchronization cost.
- Do not keep two mutable sources of truth.
- Do not hide unbounded scans, growth, fan-out, or allocation behind a tidy API.
- Do not claim a representation is optimal without workload constraints and,
  where performance matters, representative measurements.
- Use the relevant language skill for ownership and container semantics. Use the
  matching database skill for persistence.
