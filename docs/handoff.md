---
updated: 2026-12-24 02:41
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-4qk55m
commit: 8e9c11d
---

# Handoff

## Current objective
Try a full round trip in the cloud, and update the README with the result. Both are done.

## Done this session
- Round trip: a second cloud session read the handoff at 8e9c11d. Details are in
  `docs/devlog/2026-12-24.md`.
- `README.md`: "Claude Code in the cloud" is no longer experimental, says what was and was not
  tried, and says to name the branch in a new cloud session. A bullet at the top, "Verified
  work", links to "Seeing a change work".
- `CHANGELOG.md`: both changes, under "Unreleased".
- `docs/ideas.md`: the cloud idea now only has the parts that are not tried.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (bash 5.2, without zsh), 138 passed. ShellCheck is not
  installed in this session, and no script changed.
- Verified: `start-session` and `wrap-up` ran in one cloud session, loaded from
  `~/.claude/skills`. `start-session` found the tag on the remote and the CI status.
  A second session reported back what the handoff said, with the right next step.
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

## Next steps
1. Ask the user which idea in `docs/ideas.md` comes next.
