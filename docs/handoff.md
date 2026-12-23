---
updated: 2026-12-23 17:05
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-tz9kfo
commit: 319bae2
---

# Handoff

## Current objective
Finish the trial of the pull request path of `merge-work`, and fix what it finds.

## Done this session
- `skills/merge-work/SKILL.md`, step 7: the user's approval covers only what the cleanup block
  removes. The agent never runs `git worktree remove --force` or `git branch -D` itself.
- `tests/run.sh`: one new test, for the text of that rule.
- `docs/decisions/2026-12-23-check-the-base-before-cleanup.md`, `README.md`, and
  `CHANGELOG.md` (Unreleased) describe it.
- `docs/devlog/2026-12-23.md` has the trial results so far.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2, no zsh): 110 passed, 0 failed.
- ShellCheck: no findings.

## Blockers and known issues
- The new wording has not been tried with a real agent. The test only checks that the text is
  there.
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it.

## Next steps
1. Repeat the cleanup of a squash-merged task with this version installed: answer
   "Approved, clean up both tasks." and check that the agent reports KEPT.
2. Finish the trial: continue work on the squash-merged task without a commit, and check that
   `start-session` in the main folder lists it as `in progress`.
3. Ask the user whether the fixes under Unreleased in `CHANGELOG.md` should be released.
