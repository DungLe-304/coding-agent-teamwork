---
updated: 2026-12-22 19:00
last_agent: Claude Code
status: wrapped up
branch: feat/helper-agents
commit: f6214ce
---

# Handoff

## Current objective
v1.4, helper agents: the main agent of a session keeps the handoff, and a helper (a subagent,
or another tool it calls) does one task and reports back. It is implemented and documented
on `feat/helper-agents`, and waits for the user's review and a trial with real helpers.

## Done this session
- `skills/project-setup/SKILL.md`, `AGENTS.md`, `examples/demo-project/AGENTS.md`: two new
  bullets at the start of the Session protocol, "Helper agents" and "Using helpers".
- `global-rules.md`: a "Helper agents" section, and a line on helpers in the hard rule about
  one agent per checkout.
- `skills/start-session/SKILL.md`, `skills/wrap-up/SKILL.md`, `skills/log-decision/SKILL.md`:
  what a helper does instead. `start-session` repeats step 7 once before the first edit if
  the marker could not be written. `wrap-up` waits for running helpers or stops them.
- `skills/maintenance/SKILL.md`: unchanged. Step 1 already covers the new bullets.
- `tests/run.sh`: 3 new tests. They only check text, not how agents behave.
- `README.md`, `CHANGELOG.md` (Unreleased), `docs/project-brief.md`, and the decision note
  `docs/decisions/2026-12-22-main-agent-owns-the-handoff.md`.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` with `/bin/bash`: 102 passed, 0 failed (bash 3.2.57).
- ShellCheck is not installed on this Mac, so it was not run locally.

## Blockers and known issues
- No real helper has been tried, neither a subagent nor any combination of the three tools.
- It is not known whether Antigravity's subagents, or Codex called through its Claude Code
  plugin, load `AGENTS.md`. The opening text is there for helpers that do not.

## Next steps
1. Fix what the user's review of `feat/helper-agents` finds, if anything.
2. Try the rules with real helpers. The user does this after the review, and has to run
   `./install.sh` first. Then update the "Untested" paragraph in `README.md`.
3. Merge `feat/helper-agents` into `main`, unless the decision note above is already there.
   Then release v1.4.0, unless `git tag` already lists it: date it in `CHANGELOG.md` first.
4. Postponed by the user: try the pull request path of `merge-work` with real agents on a
   small side repo, and check the `.DS_Store` offer and the one-window-at-a-time wording
   in the same run.
5. Postponed by the user: in block 3 of `skills/start-session/SKILL.md`, stop showing new
   uncommitted work in the worktree of a merged task as `merged` (see `docs/ideas.md`).
