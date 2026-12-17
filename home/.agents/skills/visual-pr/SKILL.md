---
name: visual-pr
description: >
  Only use when the user explicitly names visual-pr. Draft a pull request
  description with a short visual outline. Create or update a remote pull
  request only when the user requests that action.
---

# Visual pull request description

## Choose the requested action

| Request | Action |
| --- | --- |
| "visual-pr", "describe this PR", "draft a description" | Return Markdown in chat. Save a file only if requested. |
| "Update the description of PR 42" | Edit only the specified PR body. |
| "Open a PR" or "create a draft PR" | Create a remote PR using the requested base, head and draft status. |

When intent is unclear, provide the text. A request to write a description
does not authorize committing, pushing, creating a remote draft, or editing
an existing PR. Keep commits and pushes within explicit user instructions.

## Write the description

1. Establish the target and comparison base. For local work, inspect branch
   status, commits and the relevant diff. Distinguish committed changes from
   pending work. For a remote PR, use its actual base and head. Keep unrelated
   local edits out of the description.
2. Read the relevant ticket, full change and enough surrounding code to
   explain the effect. Identify tests that actually ran and any material gap.
3. Use the repository's PR template when present. Otherwise use the
   [description template](references/pr_description_template.md). Preserve
   required checklists, human notes and issue links. Include a small visual
   only when it makes the change clearer.

## Publish only on request

- **Update:** verify the repository, PR number, state, head and current body.
  Recheck before writing. If someone edited the body, reconcile their changes
  first. With GitHub CLI, use `gh pr edit <number> --body-file -` with the
  reviewed Markdown on stdin in the verified repository.
- **Create:** check for an existing PR for that head and base. Distinguish a
  failed lookup from an empty result. If the branch is not published and a
  push was not requested, return the text and identify the missing step.
  Use the available PR integration with explicit base and head.
- Verify the resulting PR and body. If the result is uncertain, check the
  remote state before retrying. Report the verified URL and action, or return
  the draft with the specific blocker. Never invent file links or publication
  status.
