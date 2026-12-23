---
updated: 2026-12-23 17:45
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-fm729a
commit: fb8f119
---

# Handoff

## Current objective
Improve two of the limitations in `README.md`: skills with the same name, and the cleanup
rules of `merge-work`.

## Done this session
- `install.sh`, `uninstall.sh`, `lib/common.sh`, `lib/skill-descriptions.txt`: a user's own
  skill with the name of one of ours is kept and named in the output.
- `tests/run.sh`: seven new tests.
- `README.md`, `CHANGELOG.md`, `AGENTS.md`, and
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
1. Add a guard against `git branch -D` and `git worktree remove --force`, with what each
   tool offers: a hook in `skills/merge-work/SKILL.md`, Codex rules, Antigravity hooks.
