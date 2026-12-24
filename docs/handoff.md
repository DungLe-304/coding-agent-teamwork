---
updated: 2026-12-24 02:18
last_agent: Claude Code
status: in progress
branch: claude/project-thread-l9niyr
commit: 7140ab7
---

# Handoff

## Current objective
v1.7.0: one Verify step for all three tools. `AGENTS.md` says how to see a change work, and
the handoff says what was and was not verified.

## Done this session
- `skills/project-setup/SKILL.md`: "The Verify section" in step 3, and a Verify rule in the
  Session protocol. The same protocol is in `AGENTS.md` and `examples/demo-project/AGENTS.md`.
- `skills/project-setup/templates/handoff.md` and its two copies: Tests, Verified, and Not
  verified lines.
- `global-rules.md`, and the skills `wrap-up`, `start-session`, `split-work`, `merge-work`, and
  `maintenance`: use the section and the lines.
- `README.md`, "Seeing a change work": the result of a trial with the three tools.
- `skills/start-session/SKILL.md`, step 6: a task whose worktree is hidden by a sandbox is
  `unknown uncommitted`, not `no worktree`. Found when Antigravity ran `merge-work`.
- Verify sections for this repo and the demo project, seven tests in `tests/run.sh`, `README.md`,
  `CHANGELOG.md`, and [[2026-12-24-verify-section-in-agents-md]].

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (bash 5.2, with zsh), 138 passed. ShellCheck: no findings.
- Verified: `install.sh claude` with a temporary HOME installed the seven skills and the new
  rules, and `uninstall.sh claude` removed them.
  In a trial by the user, Claude Code, Codex, and Antigravity followed the rule in
  `start-session` and `wrap-up`. The commands under "Verified" in their handoffs gave the
  same output when run again.
- Not verified: the Verify steps of `project-setup`, `maintenance`, `split-work`, and
  `merge-work`, and the rule for helpers. That needs real sessions in the tools.

## Blockers and known issues
- Not tried: `wrap-up` and the other skills in a cloud session.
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
1. Put the result of the second trial (`project-setup`, `maintenance`, `split-work`,
   `merge-work`, and a helper) into the README section "Seeing a change work" and the devlog.
2. Prepare v1.7.0 in `CHANGELOG.md`, and release it from `main`, unless
   `git ls-remote --tags` already lists it.
