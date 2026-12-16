# Base-layer patterns

Read this reference when writing new C modules in the default style, or when a
repository already uses arenas, `String8`-style strings, nil sentinels, or
lanes. These patterns follow Ryan Fleury's articles and the RAD Debugger
`src/base` layer; adapt names to the repository.

## Layering

- Keep a small base layer that everything else depends on: fixed-width type
  aliases, arenas, strings, math, and thin OS wrappers (memory, files, threads,
  time). Higher layers depend on it, never the reverse.
- Keep OS-specific code behind the OS wrapper so the rest of the program does
  not include platform headers.

## Arenas

An arena hands out memory by bumping a position and frees everything at once.
This C23 sketch requires `<stdckdint.h>` and the usual size and integer headers:

```c
typedef struct Arena { uint8_t *base; size_t reserved, committed, pos; } Arena;
typedef struct Temp { Arena *arena; size_t pos; } Temp;

[[nodiscard]] void *arena_push(Arena *a, size_t size, size_t align); // zeroed
[[nodiscard]] static void *arena_array(Arena *a, size_t count, size_t size, size_t align) {
    size_t bytes;
    if (ckd_mul(&bytes, count, size)) return nullptr;
    return arena_push(a, bytes, align);
}
#define push_array(a, T, n) ((T *)arena_array((a), (n), sizeof(T), alignof(T)))

static Temp temp_begin(Arena *a) { return (Temp){a, a->pos}; }
static void temp_end(Temp t)     { t.arena->pos = t.pos; }
```

- Reserve a large address range (`mmap` with `PROT_NONE`, `VirtualAlloc` with
  `MEM_RESERVE`) and commit pages as `pos` grows. A gigabyte reservation costs
  address space, not memory, on 64-bit systems.
- Compute the aligned end with `ckd_add` and fail cleanly when it exceeds the
  reservation; return `nullptr` or the repository's error value, and mark the
  push function `[[nodiscard]]`.
- Zero pushed memory by default so new objects start in their zero state. Offer
  a `_no_zero` variant only for buffers that are written before being read.
- `temp_begin`/`temp_end` give a nested lifetime inside an arena: everything
  pushed after `temp_begin` disappears at `temp_end`.

## Scratch arenas

- Keep two or more scratch arenas per thread in thread-local storage. A
  function needing temporary memory takes one, wraps its use in a `Temp`, and
  ends it before returning.
- A function that also receives an output arena must ask for a scratch arena
  that is not that output arena (RAD Debugger's `scratch_begin(conflicts,
  count)`). Otherwise ending the scratch can roll back the caller's results.
- Never return pointers into scratch memory.

## Strings

```c
typedef struct String8 { uint8_t *str; size_t size; } String8;
#define str8_lit(s) ((String8){(uint8_t *)(s), sizeof(s) - 1})
```

- Pass `String8` by value. Substrings, prefixes, and splits are new
  pointer/size pairs into the same bytes, with no copy.
- Functions that build strings take an `Arena *` and return a `String8` in it.
  Build lists of pieces and join them once instead of repeated reallocation.
- Convert to a NUL-terminated copy only at libc and OS calls.

## Zero is initialization, and nil sentinels

- Design every struct so `{}` is a valid empty value: empty lists, zero counts,
  default flags.
- For linked structures and lookups, use a shared nil object instead of NULL:

```c
typedef struct Node Node;
struct Node { Node *next; String8 name; int value; };
static Node nil_node = {.next = &nil_node};

Node *node_find(Node *first, String8 name); // returns &nil_node when absent
```

- Reading through the nil object is always safe and yields zeros, so callers
  can chain lookups without NULL checks. Never write to it; keep it `static` and
  check for it (`n == &nil_node`) before mutation.

## Lifetimes and handles

- Store indexes or handles (index plus generation counter) instead of raw
  pointers for anything referenced across frames or threads, and check the
  generation on use.
- Free lists inside an arena recycle fixed-size objects without returning them
  to the OS.

## Multi-core by default

- Start one lane (thread) per core and run the same entry point on all of them.
  Each lane computes its range from its index and the lane count:

```c
uint64_t first = count * lane_idx / lane_count;
uint64_t one_past_last = count * (lane_idx + 1) / lane_count;
```

- Write results into per-lane slots, wait at a barrier, then combine. Single-lane
  steps run on lane 0 between barriers, and the next barrier publishes their
  results to every lane.
- Store the lane index, lane count, barrier, and scratch arenas in a per-thread
  context so ordinary code can query them without extra parameters.
- Organize mutations so each lane writes only its own data. Reach for atomics
  only for counters and hand-off points, and verify with ThreadSanitizer.

## Sources

- `https://www.dgtlgrove.com/p/untangling-lifetimes-the-arena-allocator`
- `https://www.dgtlgrove.com/p/multi-core-by-default`
- `https://www.dgtlgrove.com/p/multi-threading-and-mutation`
- `https://github.com/EpicGamesExt/raddebugger/tree/master/src/base`
