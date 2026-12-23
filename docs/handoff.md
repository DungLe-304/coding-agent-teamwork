---
updated: 2026-12-22 20:58
last_agent: Claude Code
status: in progress
branch: claude/project-thread-9lgoz6
commit: 3eacee9
---

# Handoff

## Current objective
Make the start of the README show all three things the project does now: handoffs, parallel
work, and helper agents. Rename the project to `coding-agent-teamwork`.

## Done this session
- `README.md`: the introduction lists the three features, each with a link to its section,
  and says that the setup never launches an agent. The comparison table's "Main purpose"
  row matches.
- Renamed the project in `README.md`, `AGENTS.md`, `docs/project-brief.md`, and
  `CHANGELOG.md`. The marker lines and backup folder keep the old name: see
  `docs/decisions/2026-12-22-rename-to-coding-agent-teamwork.md`.
- No rule, skill, script, or test changed.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2): 102 passed, 0 failed. zsh is not installed there, so
  the skill blocks ran only in bash.
- ShellCheck was not run locally: no script changed, and CI runs it.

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
