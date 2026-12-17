---
name: show-me
description: >
  Use when the user wants a visual explanation, diagram, comparison, layout
  sketch or interactive illustration. For ordinary code walkthroughs use
  explaining-code. A request to see source text alone needs no diagram.
---

# Show me

Choose the smallest visual that answers the question. Use real names from
the conversation or source. Label invented examples and estimates. Start
with the visual when it stands on its own.

| What the reader needs | View |
| --- | --- |
| Order and responsibility | A numbered flow or sequence diagram with named participants |
| Available transitions | States connected by arrows labeled with events |
| Alternatives | Aligned views with the same labels, units and scale |
| Ownership | A shallow tree with a note at the relevant boundary |
| Exact edits | A focused diff with enough context to identify the change |
| Spatial layout or interactive behavior | A sketch or a focused HTML file |

## Make the view readable

Prefer a fenced `text` block when renderer support is unknown. Use Mermaid
when the destination supports it or the user requests its source. Use words
or symbols as well as color. Stack comparisons on narrow screens. Name what
an arrow means if it could indicate either a call or returned data.

```text
Draft ──submit──▶ In review ──approve──▶ Published
  ▲                   │
  └──request edits────┘
```

Check the arrows, branches, labels and units against the source. Explain
only what the reader cannot infer from the view. Add another view only if
it answers a different question.

## When interaction helps

Use HTML when the reader needs to toggle states, inspect a layout, or explore
a relationship that a static view hides. Keep one question per illustration.
Use self-contained assets where practical, escape input, label controls and
support keyboard navigation. Avoid exposing private data in shared files.

Use the requested destination or an available preview workspace. Check the
main interaction and narrow layout when a preview is available. Return the
actual path or link. If preview is unavailable, say what was checked and
include a readable summary. Do not assume a desktop opener or editor plugin.
