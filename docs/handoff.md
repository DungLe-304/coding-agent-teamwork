---
updated: 2026-12-24 00:53
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-l9niyr
commit: 2517a56
---

# Handoff

## Current objective
Make the setup work in Claude Code's cloud sessions.

## Done this session
- `skills/start-session/SKILL.md`: step 5 finds tags on the remote, and works where `gh pr`
  is refused.
- `skills/wrap-up/SKILL.md`: warns about work that is not pushed in a cloud session.
- `README.md`: "Claude Code in the cloud", and an FAQ entry about approval in auto mode.
- `tests/run.sh`: three new tests.
- `docs/ideas.md`: more ideas, such as one Verify step for all three tools.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2, with zsh): 131 passed, 0 failed. ShellCheck: no findings.

## Blockers and known issues
- The setup script in the README has not been tried in a real cloud environment, so it is not
  known whether Claude Code loads the skills it installs.
- Not tried: Claude Code on Windows, any of the three tools in WSL, and `merge-work` in
  Antigravity.
- The text in `docs/assets/overview.svg` is drawn as outlines, so it cannot be edited as text.
- The `unknown uncommitted` line has not been tried with a real agent.
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it.

## Next steps
1. Try the setup script from the README in a real cloud environment: add it, start a new
   session on this repo, and run `/start-session`. Update "What was tried" in `README.md`.
2. Then release v1.6.0 from `main`, unless `git ls-remote --tags` already lists it. Date the
   Unreleased section of `CHANGELOG.md` first.
3. Ask the user about the Verify step in `docs/ideas.md`.
