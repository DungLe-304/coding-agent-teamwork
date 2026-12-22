---
updated: 2026-12-22 03:39
last_agent: Claude Code
status: wrapped up
branch: feat/parallel-tasks
commit: 4b91568
---

# Handoff

## Current objective
v1.3, parallel mode: several agents on one project, each in its own worktree, on its own
branch, with its own handoff. It is implemented and documented on `feat/parallel-tasks`,
and has not been tried with real agents yet.

## Done this session
- `skills/split-work/` and `skills/merge-work/`: new, run by name only.
- `skills/start-session/SKILL.md`: reads the task handoff on a task branch, lists the other
  tasks (block 3), and checks and writes the session marker (blocks 4 and 5).
  A task that continues after its merge no longer shows as `merged`.
- `skills/wrap-up/SKILL.md`, `skills/maintenance/SKILL.md`, `skills/log-decision/SKILL.md`,
  `skills/project-setup/SKILL.md`: the matching changes for parallel tasks.
- Session protocol in its three copies, `global-rules.md`, and the handoff template with
  the new status `ready`.
- `tests/run.sh`: 20 new tests, with real merges. The skill blocks run in bash and in zsh,
  and must print the same.
- `README.md`, `CHANGELOG.md` (Unreleased), `docs/project-brief.md`, `docs/ideas.md`, and
  four decision notes dated 2026-12-22: `one-handoff-per-task`,
  `worktrees-beside-the-repo`, `do-not-launch-agents`, and `session-marker`.

## Modified / uncommitted files
None.

## Test/build status
- `/bin/bash tests/run.sh`: 96 passed, 0 failed (bash 3.2.57, zsh 5.9).
- The whole flow, from split to cleanup, also ran once in a scratch copy of the demo
  project, with the skill commands typed by a script in zsh. No agent took part.
- ShellCheck is not installed on this Mac, so it was not run locally.

## Blockers and known issues
- Not tested: how Codex and Antigravity behave in a worktree, and whether agents follow
  the new skills as written.
- Commits added to a task branch after its merge can still show as `merged`, but only if
  the handoff was not updated with them (see the decision note `one-handoff-per-task`).
- New work in the worktree of a merged task shows as `merged` until it is committed, even
  if its handoff says `in progress`. The list does show the number of uncommitted files.
  The user decided to keep this limit for v1.3 (see `docs/ideas.md`).

## Next steps
1. After the user's review, merge `feat/parallel-tasks` into `main`, unless
   `skills/split-work/` is already there.
2. Before the release, test parallel mode with two different tools on a small side repo
   (see `docs/ideas.md`). The user has to run `./install.sh` first.
3. Release v1.3.0, unless `git tag` already lists it: date the Unreleased section in
   `CHANGELOG.md`, and wrap up in the release commit.
