---
updated: 2026-12-24 15:38
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-grin6l
commit: d00751f
---

# Handoff

## Current objective
Release v1.9.0: shorter rules that lose no safety rule.

## Done this session
- The user tried the shorter rules in the three tools. The results are in
  `docs/devlog/2026-12-24.md`.
- `skills/wrap-up/SKILL.md`: the devlog includes an earlier session that was not wrapped up, with
  a test in `tests/run.sh`.
- `global-rules.md` and the Session protocol: what "wrap up" must leave behind, after a trial in a
  project from v1.0.1 failed there.
- `.github/workflows/ci.yml`: the WSL install waits between its tries.
- `CHANGELOG.md`: dated v1.9.0. `README.md` and `docs/ideas.md`: the handoff from the cloud to Codex.

## Modified / uncommitted files
None.

## Test/build status
- Tests: every test of `tests/run.sh` on Linux (Bash 5.2, without zsh), 145 passed. ShellCheck is
  clean.
- Tests before the change to `wrap-up`: macOS Bash 3.2.57 reported 144 passed, 0 failed. Skill blocks matched in zsh 5.9.
  The six Windows-only tests returned without running their checks.
- Verified: `install.sh` in a temporary HOME wrote the new rules for the three tools and kept a
  line of the user's own. `uninstall.sh` left only that line.
- Verified by the user's trial: the three tools followed the shorter rules for helpers, milestones,
  Verify, the session marker, and the session end, in one run each.
- Verified by the user's trial, in a project from v1.0.1: Claude Code updated the handoff at a
  milestone, and Codex asked before it took over the open session. After the last change to the
  rules, Codex read the `wrap-up` skill, set `status: wrapped up`, and named Claude Code's work.
- Verified by the user's trial of parallel tasks: Codex and Antigravity each stayed within their task
  and left `AGENTS.md` and `docs/handoff.md` alone. `merge-work` applied their notes.
- Not verified: the shorter rules on Windows. The trial did not cover them.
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
1. Release v1.9.0 from `main`, unless `git ls-remote --tags` already lists it.
2. A short section with review rules that all three tools share, so that one agent can review what
   another wrote. The user chose this as the next feature.
