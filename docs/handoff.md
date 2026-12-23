---
updated: 2026-12-23 17:54
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-fm729a
commit: 4ef03b7
---

# Handoff

## Current objective
Release v1.4.3: a user's own skill that has the name of ours is kept.

## Done this session
- `README.md`: what happens to a user's own skill, in "Where files are installed", the FAQ,
  and "Limitations".
- `CHANGELOG.md`: dated v1.4.3. The fix itself is described in
  `docs/decisions/2026-12-23-keep-same-named-user-skills.md`.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2, with zsh): 117 passed, 0 failed.
- ShellCheck: only an info note (SC2015) on an older line of `tests/run.sh`.

## Blockers and known issues
- Only Claude Code has run `merge-work` in a trial, not Codex or Antigravity.
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it.

## Next steps
1. Release v1.4.3 from `main`, unless `git tag` already lists it.
2. Nothing else is planned. Ask the user what to do next; `docs/ideas.md` has candidates.
