---
date: 2026-12-22
status: accepted
---

# Give each parallel task its own handoff

## Context

With the v1.2 files, two branches that both wrap up on the same day conflict in
`docs/handoff.md`, `docs/devlog/<date>.md`, and `CHANGELOG.md`.

## Options considered

- **A. One handoff and one devlog per task,** named after the branch. Changes to shared
  files wait under "For the merge".
- **B. Keep one shared handoff** and resolve the conflicts at each merge.

## Decision

Option A. For branch `task/csv-export`, the handoff is
`docs/handoffs/task-csv-export.md`. If that file exists for the current branch, it
replaces `docs/handoff.md`. `merge-work` folds it into `docs/handoff.md` and removes it.

## Reasoning

- With separate files, the same two branches merge without conflicts.
- B conflicts at every merge, and one file cannot describe two tasks in progress.

## Consequences

- With no task handoff for the current branch, nothing changes.
- A merge without the fold leaves the task handoff behind. `start-session` prints a note
  about it.
- After a squash merge, the branch is not part of its base. The task list then looks for
  commits on the base, made since the task branched off, that contain the exact version
  of the handoff that is on the branch now. Checking only that the base touched the
  handoff was not enough: work that continued after the fold still showed as `merged`.
- Commits added after a merge can still show as `merged`, but only if the handoff was not
  updated with them. `merge-work` checks the commits before it cleans up, so they are not
  lost: see [[2026-12-23-check-the-base-before-cleanup]].
- A task whose handoff has uncommitted changes in its worktree is not `merged` either. The
  list then shows the status from that handoff. Other uncommitted files do not change the
  label, only the count: a stray `.DS_Store` would otherwise bring a merged task back.
- `git rm` refuses to remove a file that a merge has staged but not committed, so the
  fold uses `git rm -f` for the task handoff.
- Related: [[2026-12-22-worktrees-beside-the-repo]]
