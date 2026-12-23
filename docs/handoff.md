---
updated: 2026-12-23 16:35
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-hp14o9
commit: 1b4c2e4
---

# Handoff

## Current objective
Fix the `merged` label in the task list of `start-session`.

## Done this session
- `skills/start-session/SKILL.md`, step 6: a task is only `merged` if the handoff in its
  worktree is the same as the committed one. Otherwise the list shows the status from the
  worktree. `merge-work` uses the same list and needed no change.
- `tests/run.sh`: one new test, for a normal merge and a squash merge.
- `docs/decisions/2026-12-22-one-handoff-per-task.md` describes the new behavior, and the
  idea is gone from `docs/ideas.md`.
- `CHANGELOG.md`: a fix under Unreleased.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2, skill blocks also in zsh 5.9): 109 passed, 0 failed.
- ShellCheck: no findings.

## Blockers and known issues
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it.

## Next steps
1. Postponed by the user: try the pull request path of `merge-work` with real agents on a
   small side repo, and check the `.DS_Store` offer and the one-window-at-a-time wording
   in the same run.
2. Ask the user whether the fix under Unreleased in `CHANGELOG.md` should be released now
   or together with later changes.
