---
updated: 2026-12-22 02:25
last_agent: Claude Code
status: in progress
branch: test/interrupted-session
commit: dce4afd
---

# Handoff

## Current objective
Build v1.2, one goal at a time:
1. Skill selection in `project-setup`
2. Stop the handoff-commit loop after a push or release
3. Test an interrupted session

## Done this session
- Goal 1 is done: `project-setup` has a new step 2, "Choose recommended skills",
  and `maintenance` points to it. Decision:
  [[2026-12-22-portable-recommended-skills]]. The user tried it with Claude Code on a
  small Python CLI repo, and it passed.
- Goal 2, option A: the handoff leaves out push, pull request, CI, tag, and release
  status, and `start-session` looks it up. Decision:
  [[2026-12-22-handoff-leaves-out-remote-status]]. Changed: `global-rules.md`, the
  Session protocol and its copies, the handoff template and its copies,
  `skills/wrap-up/SKILL.md`, `skills/start-session/SKILL.md`, `tests/run.sh`,
  `README.md`, `CHANGELOG.md`, `docs/ideas.md`.
- `start-session` prints a note instead of a false "history was rewritten" warning
  after a squash merge. The trade-offs are in the same decision note.
- Goal 3 is prepared: the plan and the pass, partial, and fail criteria are in
  `docs/devlog/2026-12-22.md`. The test has not been run.

## Modified / uncommitted files
None.

## Test/build status
- `/bin/bash tests/run.sh`: 76 passed, 0 failed (bash 3.2.57). Only files in `docs/`
  changed since then.
- ShellCheck is not installed on this Mac, so it was not run locally.

## Blockers and known issues
Goal 3 waits for the user, who runs `./install.sh` from this branch and then the test
in `~/skill-trial`.

## Next steps
1. Get the evidence from the user and judge it with the criteria in
   `docs/devlog/2026-12-22.md`. Fill in its Result section, even if the test failed.
2. Change "A real handoff" in `README.md` only if the result changes what it says, and
   remove the finished idea from `docs/ideas.md`.
3. Ask before every commit, push, merge, tag, or release.
