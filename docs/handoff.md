---
updated: 2026-12-23 16:03
last_agent: Claude Code
status: in progress
branch: claude/project-thread-dasw7r
commit: 0bcdec6
---

# Handoff

## Current objective
Make the cleanup step of `merge-work` keep a task that is not fully in its base branch.

## Done this session
- `skills/merge-work/SKILL.md`, step 7: checks `git merge-base --is-ancestor` before
  removing anything, and that the worktree is still on the task's branch. If either does
  not pass, it keeps both the worktree and the branch. See
  `docs/decisions/2026-12-23-check-the-base-before-cleanup.md`.
- `tests/run.sh`: six `test_clean_up_*` tests that run that block.
- `README.md`, `CHANGELOG.md`, and `docs/decisions/2026-12-22-one-handoff-per-task.md`
  match the new behavior.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2): 108 passed, 0 failed. zsh is not installed there, so
  the skill blocks ran only in bash.
- ShellCheck: no findings.

## Blockers and known issues
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.

## Next steps
1. Point local clones at the new address, unless `git remote -v` already shows
   `coding-agent-teamwork`.
2. Postponed by the user: try the pull request path of `merge-work` with real agents on a
   small side repo, and check the `.DS_Store` offer and the one-window-at-a-time wording
   in the same run.
3. Postponed by the user: in block 3 of `skills/start-session/SKILL.md`, stop showing new
   uncommitted work in the worktree of a merged task as `merged` (see `docs/ideas.md`).
