---
date: 2026-12-19
status: accepted
---

# How to detect a stale handoff

## Context
An agent can run out of usage before "wrap up", or commit more work after the
handoff was written. `git status` is clean in the second case, so the next agent
would trust an outdated handoff.

## Options considered
- Store the current commit in the handoff and list everything after it. A file
  cannot contain the hash of the commit that saves it, so this would warn after
  almost every normal wrap-up.
- List the commits after the last one that changed `docs/handoff.md`. This is
  exact, but only if the handoff is tracked and has no uncommitted changes.
- Combine both: use git's history of the file, and fall back to the stored
  commit when the file is untracked, ignored, or has uncommitted changes.

## Decision
Combine both. In addition:
- `status: in progress | wrapped up` shows whether the session was cut off.
- `git merge-base --is-ancestor` detects rewritten history.
- A different branch is only mentioned if the stored commit is part of the
  current branch, because that is a normal merge or new branch.
- Merge commits are not listed.

## Reasoning
A warning that appears every time gets ignored, so a normal wrap-up must be
quiet. Checking whether the stored commit exists is not enough to detect a
rebase, because the old commits usually stay in the local repository.

## Consequences
- Amending the commit the handoff points to counts as rewritten history.
- The commands are in `skills/start-session/SKILL.md`. `tests/run.sh` runs them
  from there in throwaway repositories.
- Handoffs without the new fields still work, with fewer checks.
