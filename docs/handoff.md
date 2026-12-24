---
updated: 2026-12-24 23:09
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-cdshr6
commit: 36e5a31
---

# Handoff

## Current objective
Make agents run the Bash blocks of the skills as written.

## Done this session
- `skills/start-session/SKILL.md` and `skills/merge-work/SKILL.md`: run each block as written, also when a
  task follows the skill's name, and name every block that was skipped or changed.
- `tests/run.sh`: a test that both skills say so.
- `CHANGELOG.md`: added to v1.10.1, which is not released yet.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2 and zsh), 149 passed.
- ShellCheck, in the version of Ubuntu's package, reports one SC2015 note in `tests/run.sh`, on a
  line that this session did not change. CI may use another version.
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
1. Release v1.10.1 from `main`, unless `git ls-remote --tags` already lists it.
2. `skills/merge-work/SKILL.md`: tell the agent to run a check on its own, and to read its result before
   the step that it guards. In the trial, Claude Code ran the check for uncommitted changes and
   `git merge` in one call, so the merge would have run even if the check had found something.
3. `skills/project-setup/SKILL.md`, "The Code Review Rules section": ask for the whole text in the
   preview. In both trials, the agent described the two standard points instead of showing them. The
   files were right, so this can wait for the next version. `maintenance` points to the same section.
4. Try that step of `maintenance` in Codex and Antigravity.
