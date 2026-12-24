---
updated: 2026-12-24 23:24
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-lne987
commit: 20b7d28
---

# Handoff

## Current objective
Prepare v1.10.2: `merge-work` cannot merge past its own check, and the review rules are shown in full
before the user approves them.

## Done this session
- `skills/merge-work/SKILL.md`: the merge block checks for uncommitted changes and stops if there are any.
  Each block runs in a call of its own.
- `skills/start-session/SKILL.md`: the marker is written only after the output of the check is read.
- `skills/project-setup/SKILL.md`, `skills/maintenance/SKILL.md`: the preview has the whole text of the Code
  Review Rules, word for word.
- `tests/run.sh`: five tests for this. `CHANGELOG.md`: v1.10.2.
- `docs/decisions/2026-12-24-check-in-the-merge-block.md`: why the check is in the block.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2), 154 passed. The tests of the merge block and of tasks also
  passed with zsh installed.
- Verified: the merge block from an installed skill, in Bash and in zsh. With a new file it printed STOPPED
  and the file, and merged nothing. In a clean checkout it merged and waited for the commit.
- Not verified: whether an agent runs each block on its own, and shows the whole text of the Code Review
  Rules. Only a real session shows that.
- ShellCheck reports nothing.
- Tried by the user, who reported the result, in Claude Code on a Mac: after `/start-session fix the login
  bug`, it ran all five blocks as written, by its own account. One run.
- Tried by the user, who reported the result, in Claude Code on a Mac: `merge-work` with extra words after
  its name merged and removed the finished task, and left the unfinished one with its uncommitted
  file. It shortened no block, by its own account. The user's git output confirms the end state. One run.
- Not verified: the same rule in Codex and Antigravity, and `merge-work` with a task that it must keep.
- Verified: the task list block from an installed skill, with `$0` to `$3` replaced by words as Claude
  Code does, printed the real state of a task, in Bash and in zsh. With the old `$1` it printed `unknown`.
- Tried by the user, who reported the result, in Claude Code on a Mac: after `/start-session fix the login
  bug`, the skill text of v1.10.0 had "the" in place of `$1`. With this branch it kept `$*`, and the
  block, run as written in zsh, printed the real state of a task.
- Not verified: that block in a real session with a merged task, or a worktree that is missing or
  cannot be read. Only tests cover these.
- Verified: `install.sh claude` in a temporary HOME printed "7 installed", with the new text in the
  three changed skills. `uninstall.sh claude` ran through.
- Verified: the status block of `start-session` on this branch, without a pull request, printed no
  line about comments. Its `jq` filter, on a made-up answer, printed two open comments and left out
  the resolved one.
- Tried by the user, who reported the result, in the three tools: each found both planted problems, left out style,
  and edited nothing. Codex answered a review with a wrong finding as the rules say.
- Tried by the user, who reported the result: the status block, at 7bbf477, printed the open comment of a real pull
  request, in macOS Bash and in zsh.
- Not verified: that the block prints "none" on GitHub after a comment is resolved. Only a test with
  a fake `gh` covers it, and more than 100 comments were never tried.
- Tried by the user, who reported the result, in Claude Code: `maintenance` and `project-setup` each added the Code
  Review Rules before the Session protocol, with the two standard points word for word, and only
  after approval.
- Not verified: the WSL retry after a failed service restart. It needs a download error on the runner.
- Not verified: that step in Codex and Antigravity. Nobody has run it there.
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
1. Try `merge-work` in Claude Code with a file that appears after its first check, and `maintenance` in a
   project without Code Review Rules. Record the result here and in the devlog.
2. Release v1.10.2 from `main`, unless `git ls-remote --tags` already lists it.
3. Try the Code Review Rules step of `maintenance` in Codex and Antigravity.
