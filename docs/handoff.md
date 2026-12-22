---
updated: 2026-12-22 03:25
last_agent: Claude Code
status: in progress
branch: feat/parallel-tasks
commit: e6b7ce9
---

# Handoff

## Current objective
v1.3, parallel mode: several agents on one project, each in its own worktree, on its own
branch, with its own handoff. The user approved the design.

## Done this session
- `tests/run.sh`: tests for the task handoff, the task list, the session marker, and
  real merges. The skill blocks run in bash and in zsh, and must print the same.
- `skills/split-work/` and `skills/merge-work/`: new, run by name only.
- `skills/start-session/SKILL.md`, `skills/wrap-up/SKILL.md`, `skills/maintenance/SKILL.md`,
  `skills/log-decision/SKILL.md`: task handoffs, the task list, and the session marker.
- Session protocol in its three copies, `global-rules.md`, and the handoff template.

## Modified / uncommitted files
None.

## Test/build status
- `/bin/bash tests/run.sh`: 94 passed, 0 failed (bash 3.2.57, zsh 5.9).
- ShellCheck is not installed on this Mac, so it was not run locally.

## Blockers and known issues
None.

## Next steps
1. Documentation: `README.md`, `CHANGELOG.md` (Unreleased), `docs/ideas.md`, and
   decision notes for one handoff per task, worktrees beside the repo, not launching
   agents, and the session marker.
2. Wrap up.
