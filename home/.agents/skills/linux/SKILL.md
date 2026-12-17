---
name: linux
description: >
  Diagnose Linux-specific process, service, filesystem, permission, memory,
  resource-limit, namespace or cgroup behavior. Use for Linux system programming
  and operational changes where OS semantics matter. Skip ordinary coding or
  shell work that merely happens on Linux.
---

# Linux

Identify the failing process, operation and exact error. Establish which
machine and execution context produced it. A developer shell can have
different credentials, limits and mounts from a service on the same host.

## Establish the process view

- Check the relevant kernel, architecture, distribution and runtime. Identify
  the service manager and container boundary only if they affect the task.
  Check local manuals and installed features before using version-specific
  options.
- Match the PID to the process and start time. Recheck after a restart.
  Compare the effective user, groups, working directory, namespaces, mounts
  and resource limits that bear on the failure.
- Start with a narrow read-only observation. Use the affected process's
  `/proc/<pid>/status`, `limits`, `fd`, `mountinfo` or `cgroup` entries as
  needed. Avoid dumping environments, command lines or unrelated logs.
  Record when access restrictions prevent a conclusion.

## Choose evidence by symptom

| Symptom | What to compare |
| --- | --- |
| Access denied | Effective credentials, traversal permission on each parent, ACLs, mount flags and relevant security policy denials. |
| File exists in the shell only | Absolute path, process root, working directory, symlink targets and mount namespace. |
| Too many open files | Process descriptor count and types over time against its soft limit. Distinguish process exhaustion from system-wide exhaustion. |
| Disk full | Blocks, inodes and quota on the affected mount. Look for deleted files still held open when totals disagree. |
| Unexpected termination | Exit status or signal, supervisor history, kernel messages and memory events in the relevant cgroup. A kill signal alone does not identify the sender. |
| Slow under load | CPU quota and throttling, runnable work, memory pressure and I/O waits over the same interval. |

Example: if descriptor use grows after each completed request, compare the
types left open after the service returns to idle. Raising the limit can
delay the next failure while leaving a missing close untouched.

## Make a targeted change

For code, check descriptor ownership across errors, duplication and process
creation. Handle partial I/O and interruptions according to the particular
system call. Distinguish making a file visible from making it durable.

For configuration, find the source of the effective setting. Prefer the
narrowest change that addresses the cause. Record the previous value and a
rollback path before persistent changes. Keep disruptive actions within the
requested scope. Avoid broad permission grants or disabling protections.

Repeat the failing operation under the same identity and limits. For a service
change, check actual readiness and the original symptom. Report temporary
mitigations separately from durable fixes.

References: [Linux manual pages](https://man7.org/linux/man-pages/) and
[kernel administration guides](https://docs.kernel.org/admin-guide/).
