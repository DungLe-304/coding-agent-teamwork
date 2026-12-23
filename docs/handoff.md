---
updated: 2026-12-23 18:05
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-fm729a-2
commit: 2bd9e40
---

# Handoff

## Current objective
Improve two of the limitations in `README.md`: skills with the same name, and the cleanup
rules of `merge-work`.

## Done this session
- `install.sh`, `uninstall.sh`, `lib/common.sh`, `lib/skill-descriptions.txt`: a user's own
  skill with the name of one of ours is kept and named in the output.
- `skills/merge-work/guard.sh`, its hook in `skills/merge-work/SKILL.md`, `guards/`,
  `install.sh`, `uninstall.sh`: a guard against forced Git deletions in all three tools.
- `tests/run.sh`: fifteen new tests.
- `README.md`, `CHANGELOG.md`, `AGENTS.md`, and
  `docs/decisions/2026-12-23-keep-same-named-user-skills.md` and
  `docs/decisions/2026-12-23-guard-against-forced-deletion.md`.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2, with zsh): 125 passed, 0 failed.
- ShellCheck, now with `guard.sh`: only an info note (SC2015) on an older line of `tests/run.sh`.

## Blockers and known issues
- The guard has not been tried in a real session of Codex or Antigravity.
- Only Claude Code has run `merge-work` in a trial, not Codex or Antigravity.
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it.

## Next steps
1. Try the guard in real sessions of the three tools, and record the result in the devlog and
   in "The guard against forced deletion" in `README.md`.
