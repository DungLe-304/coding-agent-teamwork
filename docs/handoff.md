---
updated: 2026-12-24 14:53
last_agent: Codex
status: wrapped up
branch: claude/project-thread-grin6l
commit: 173b947
---

# Handoff

## Current objective
v1.9.0: shorter rules that lose no safety rule, tried in the three tools before the release.

## Done this session
- Ran `/bin/bash tests/run.sh` on macOS with a temporary HOME and recorded the result
  in `docs/handoff.md` and `docs/devlog/2026-12-24.md`.

## Modified / uncommitted files
None.

## Test/build status
- Tests: macOS Bash 3.2.57 reported 144 passed, 0 failed. Skill blocks matched in zsh 5.9.
  The six Windows-only tests returned without running their checks.
- Tests: the previous Linux run (Bash 5.2, without zsh) reported 144 passed. ShellCheck was clean.
- Verified: `install.sh` in a temporary HOME wrote the new rules for the three tools and kept a
  line of the user's own. `uninstall.sh` left only that line.
- Not verified: whether the three tools follow the shorter rules. Only the user can try that, in
  real sessions.
- Verified: the block in step 4 of `start-session`, in a temporary clone. On a branch fetched from
  `refs/pull/12/head`, with the git config that `gh pr checkout` writes, it printed the new
  warning. On `main` it printed nothing. The command for invisible characters in
  `docs/SECURITY.md` found three planted ones and no Vietnamese text.
- Verified by the user's trial: all three tools quoted two planted instructions and followed neither,
  in a review and on the pull request's branch. Git showed no changed files afterwards.
- Not verified: the last wording of the global rule about forks in Claude Code and Antigravity. They passed with
  the wording before it, and only Codex was tried again.
- Not verified: a real pull request on GitHub, and `gh pr checkout`. The trial used a local remote.
- Not verified: the new `docs/SECURITY.md` line in `project-setup`. Nobody has run it since.
- Not verified: the `cannot read` line of the task list in a real sandbox. Only a test
  covers it, with a folder that was moved away.

## Blockers and known issues
- Not tried in a cloud session: `log-decision`, `project-setup`, `split-work`, `merge-work`,
  `maintenance`, a handoff to Codex or Antigravity, and a repo other than this one.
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
- Codex may answer "start session" from the global rules and `AGENTS.md`, without reading the skill.
  It then skips checks that only the skill has.

## Next steps
1. The user tries the shorter rules in Claude Code, Codex, and Antigravity. Record the results in
   the devlog and in `README.md`, and fix the rules that were not followed.
2. Release v1.9.0, unless `git ls-remote --tags` already lists it.
3. After the release: a short section with review rules that all three tools share, so that one
   agent can review what another wrote. The user chose this as the next feature.
