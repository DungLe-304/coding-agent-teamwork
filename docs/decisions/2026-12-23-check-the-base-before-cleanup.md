---
date: 2026-12-23
status: accepted
---

# Check the base before cleaning up a task

## Context
Step 7 of `merge-work` removed the worktree and then relied on `git branch -d` to refuse
if the branch was not merged. If a branch has an upstream, `-d` compares with that upstream,
not with the base. In a test with git 2.43, it deleted a branch whose last commit was
pushed but not in the base. When it did refuse, the worktree was already gone.

## Options considered
- A: Keep relying on `git branch -d`.
- B: Check `git merge-base --is-ancestor <branch> <base>` first, and keep both the worktree
  and the branch if it does not pass.
- C: Like B, but also accept a squash merge if the base once had the same task handoff, as
  the task list in `start-session` does.

## Decision
B.

The worktree must also still be on the task's branch (`git symbolic-ref HEAD`).

## Reasoning
- A deletes work that is not in the base, without the user noticing.
- C can be wrong: commits made after the merge without a handoff update still match.
  That is good enough for a list, but not for deleting.
- The base check only looks at the branch. In a test, commits made on a detached HEAD in
  the worktree passed it and were lost with the worktree. The protocol forbids switching
  branches there, but a check is cheap.

## Consequences
- After a squash merge, the worktree is kept too, and the user cleans up both.
- The approval to clean up covers only what the block removes. In a trial with a real agent,
  the skill said never to use `-D`, but not what a general approval means. The agent had just
  shown the user the `-D` command, the user answered "Approved, clean up both tasks", and the
  agent ran it. The user now runs such a command themselves.
- `git branch -d` still runs after the check, so git can refuse as well.
- Related: [[2026-12-22-one-handoff-per-task]]
