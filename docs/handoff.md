---
updated: 2026-12-24 21:52
last_agent: Claude Code
status: in progress
branch: claude/project-thread-4lxnsn
commit: 5c32924
---

# Handoff

## Current objective
Shared review rules, so that one agent can review what another wrote.

## Done this session
- A Code Review Rules section in `AGENTS.md`, the demo project, and `project-setup`. `maintenance`
  offers it to older projects. See `docs/decisions/2026-12-24-review-rules-in-agents-md.md`.
- `start-session`: lists the unresolved review comments of an open pull request, all pages of them
  (found by the Codex review of the pull request).
- `README.md` and `CHANGELOG.md` describe both. Two new tests in `tests/run.sh`.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2, without zsh), 147 passed. ShellCheck is clean.
- Verified: `install.sh claude` in a temporary HOME printed "7 installed", with the new text in the
  three changed skills. `uninstall.sh claude` ran through.
- Verified: the status block of `start-session` on this branch, without a pull request, printed no
  line about comments. Its `jq` filter, on a made-up answer, printed two open comments and left out
  the resolved one.
- Not verified: the query for review comments against GitHub itself. The tests use a fake `gh`, and
  the cloud session refuses GraphQL.
- Not verified: whether the three tools follow the review rules. That needs real sessions.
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
1. Try the review rules in real sessions of the three tools, and the list of review comments on a
   real pull request. Then record the result in the README and here.
2. Release v1.10.0 after that, unless `git ls-remote --tags` already lists it.
