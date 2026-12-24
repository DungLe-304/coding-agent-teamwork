---
updated: 2026-12-24 22:05
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-4lxnsn
commit: 7bbf477
---

# Handoff

## Current objective
Shared review rules, so that one agent can review what another wrote.

## Done this session
- A Code Review Rules section in `AGENTS.md`, the demo project, and `project-setup`. `maintenance`
  offers it to older projects. See `docs/decisions/2026-12-24-review-rules-in-agents-md.md`.
- `start-session`: lists the unresolved review comments of an open pull request, all pages of them
  (found by the Codex review of the pull request).
- The user tried both. The results are in `docs/devlog/2026-12-24.md` and the README.
- `CHANGELOG.md`: dated v1.10.0. `README.md` describes both. Two new tests in `tests/run.sh`.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2, without zsh), 147 passed. ShellCheck is clean.
- Verified: `install.sh claude` in a temporary HOME printed "7 installed", with the new text in the
  three changed skills. `uninstall.sh claude` ran through.
- Verified: the status block of `start-session` on this branch, without a pull request, printed no
  line about comments. Its `jq` filter, on a made-up answer, printed two open comments and left out
  the resolved one.
- Verified by the user's trial, in the three tools: each found both planted problems, left out style,
  and edited nothing. Codex answered a review with a wrong finding as the rules say.
- Verified by the user's trial: the status block, at 7bbf477, printed the open comment of a real pull
  request, in macOS Bash and in zsh.
- Not verified: that the block prints "none" on GitHub after a comment is resolved. Only a test with
  a fake `gh` covers it, and more than 100 comments were never tried.
- Not verified: the Code Review Rules step of `project-setup` and `maintenance`. Nobody has run it.
- Not verified: the shorter rules on Windows. The trial did not cover them.
- Not verified: the last wording of the global rule about forks in Claude Code and Antigravity. They passed with
  the wording before it, and only Codex was tried again.
- Not verified: a real pull request on GitHub, and `gh pr checkout`. The trial used a local remote.
- Not verified: the new `docs/SECURITY.md` line in `project-setup`. Nobody has run it since.
- Not verified: the `cannot read` line of the task list in a real sandbox. Only a test
  covers it, with a folder that was moved away.

## Blockers and known issues
- Not tried in a cloud session: `log-decision`, `project-setup`, `split-work`, `merge-work`,
  `maintenance`, a handoff to Antigravity, and a repo other than this one.
- Not tried with the Verify rules: Windows, pull requests, a merged result that does not work,
  and a program that is not a command-line tool.
- Not tried: Claude Code on Windows, and any of the three tools in WSL.
- The text in `docs/assets/overview.svg` is drawn as outlines, so it cannot be edited as text.
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it.
- Codex may answer "start session" from the global rules and `AGENTS.md`, without reading the skill,
  as in the trial of v1.8.0. For "wrap up", the global rules now tell it to read the skill.

## Next steps
1. Release v1.10.0 from `main`, unless `git ls-remote --tags` already lists it.
2. Run `maintenance` in a project from v1.9.0 or older, and check that it offers the review rules.
