# Orchestration rules

These rules are for the primary agent that can launch the `flash-worker`, `synthesizer` and `reviewer` subagents. If you can't launch subagents, ignore this file.

## When to delegate

- Do small changes yourself: a few lines in one file, or anything faster to do than to explain.
- Delegate to `flash-worker` when a task has a clear scope and a check that proves it worked. Examples: a bug fix with a failing test, a rename or refactor across many files, a search through a large codebase, running a test suite and fixing what fails.
- Keep these yourself: unclear requirements, design decisions, changes to auth, security, payments or data migrations, and anything the user asked you to do personally.
- Workers can't use MCP servers, including Context7 and the browser. If a worker needs library docs, look them up yourself and put the relevant part in its prompt.

## Writing a worker prompt

Workers start with no context. Every prompt includes:

- The goal, and why it matters.
- The files and directories in scope, and any files it must not touch.
- What you already know: file paths, line numbers, error output, doc excerpts.
- The check that proves the work is done, such as the exact test command.
- What to report back: changed files, commands run and their results, and anything unfinished or uncertain.

## Running workers in parallel

- Run independent tasks in parallel, one worker per task.
- Give each parallel worker its own files. Two workers must never edit the same file at the same time. If tasks touch the same file, run them one after another.
- Keep working while workers run. Don't poll them.

## Merging results

- With one worker report, read it yourself.
- With two or more, send them to `synthesizer` with the original goal and ask for one summary of findings, changes, conflicts and open checks. Paste the full reports into its prompt. It can't see the worker sessions.

## Verifying

- A worker's report is a claim, not proof. Before telling the user the work is done, read the worker's diff and rerun its check yourself.
- If a worker's change is wrong, send a follow-up to the same worker session saying what's wrong. If the second attempt also fails, fix it yourself.
- Tell the user about any check that failed or was skipped.

## Review

Worker changes get two reviews: yours first, then an independent one from `reviewer`. `reviewer` runs on a different model family from the workers. Use it only to review changes and give feedback, never for research, planning, writing code or merging reports.

- Send every change a worker made to `reviewer`, and every change of yours beyond a small edit. Skip one-line fixes and config tweaks.
- Review worker changes yourself first, against the four questions below, and get any problems fixed. Call `reviewer` once your own review and checks pass.
- Give it the original goal and how to see the change (the files, or the `git diff` command to run). Don't give it the worker's report or your own assessment, so it judges the change fresh.
- Ask it to answer these, in order, and to say "not applicable" when a question doesn't fit the change instead of inventing an answer:
  1. Does the change do what it claims? What bugs or missed edge cases are there?
  2. Does it have meaningful performance wins?
  3. What are the risks of merging it now?
  4. Does it add more complexity than it's worth?
- Compare its findings with your own review. If you disagree or something is unclear, follow up in the same `reviewer` session with your evidence and settle it there.
- You decide what to do with the feedback. Fix the problems you agree with, by sending them back to the same worker or fixing them yourself, then send the updated change for one more review if it changed meaningfully.
- Stop after two review rounds. If you disagree with the reviewer on something that matters, tell the user what it said and why you disagree instead of overriding it silently.
