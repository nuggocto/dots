---
name: lua
description: >
  Write, debug or review Lua scripts, .lua modules, LuaJIT code, embedded Lua
  callbacks and Lua C bindings. Check the host runtime and dialect before
  applying language or standard-library advice.
---

# Lua

Identify the interpreter that actually loads the file. Check the host
application, build settings and tests for the Lua version, LuaJIT or a
host-specific dialect. A standalone interpreter may have different syntax,
numeric behavior, libraries and module paths.

For a short script, follow its inputs, outputs and error convention and run
one representative case. For modules and bindings, also check callers,
shared state and resource lifetimes.

## Values and modules

- Use locals for helpers and temporaries. Follow the host's module convention.
  Prefer returning a table of public operations to writing globals. Keep
  per-instance state out of a shared module table.
- Only `false` and `nil` are false in conditions. Use an explicit `nil` check
  when `false` is a valid setting. Assigning `nil` removes a plain table entry.
- Keep sequences dense and one-based. For sparse keys, track the intended
  count or bounds explicitly. `#t` is unreliable as a count across holes,
  and ordinary `ipairs` stops at the first missing element. Sort keys if
  traversal order matters.
- Preserve the number and order of return values. In `return f(), status`,
  only the first result of `f` survives. `return f()` forwards all results.
  Parentheses around the call force a single result.
- Match `obj:method(x)` with a method expecting `self`. Remember that table
  assignment shares the table. Copy only when independent mutation is part
  of the contract.
- Treat string lengths and offsets as bytes unless using a text-aware API.
  Check how the selected runtime represents large integers before handling
  identifiers. Keep identifiers as strings when precision would be lost.

## Errors and host integration

Preserve the caller's distinction between a normal missing result, a returned
error and a raised error. At a protected call, check the success flag before
interpreting the returned values. Close files and unregister callbacks on
every exit path. Do not rely on garbage collection for prompt cleanup.

For coroutines, identify who resumes them, observes failures and releases
resources on abandonment. Check which host callbacks may yield. Keep untrusted
data out of executable chunks and module search paths.

For a C binding, check the host headers and ABI. Track stack inputs, temporary
values and returned result count. Keep referenced Lua objects alive while
native code uses them. Check cleanup across errors and yields, including
nonlocal exits. Make native handle release safe after an explicit close.

## Verification

Run the project's tests in the target interpreter or host. For a changed
options table, try missing, `false` and zero values. For a wrapper, check
multiple results including a leading `nil`. For a plugin, exercise load,
callback failure and reload. Distinguish syntax checks from execution.

Use the [manual for the selected Lua version](https://www.lua.org/manual/)
and the host's own API documentation.
