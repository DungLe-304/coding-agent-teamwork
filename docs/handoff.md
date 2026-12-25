---
updated: 2026-12-25 06:56
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-3ryobu
commit: 9f68495
---

# Handoff

## Current objective
Make the README short, clear, and inviting, without losing the details.

## Done this session
- `README.md`: rewritten, from 575 to about 210 lines. At the user's request, it keeps the
  list of the five features from the old introduction.
- `docs/guide.md`: new, with the details that were in the README. `docs/trials.md`: new, with what was
  tried and what was not.
- `tests/run.sh`: three tests now check `docs/guide.md`, where the text they look for moved.
- `AGENTS.md` (directory map, review rules), `CHANGELOG.md`, and a decision note:
  [[2026-12-25-short-readme]].

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2), 154 passed. ShellCheck was not available here.
- Verified: the install commands of the README in a temporary HOME, for all three tools. Each printed
  "7 installed", and `uninstall.sh` removed them again.
- Verified: the README, rendered in Chromium, shows its images and tables, and every relative link and
  anchor in the README, the guide, the trials, and the security page exists.
- The entries below are from v1.10.2 and earlier. No script or skill changed since then.
- Verified: the merge block from an installed skill, in Bash and in zsh. With a new file it printed STOPPED
  and the file, and merged nothing. In a clean checkout it merged and waited for the commit.
- Tried by the user, who reported the result, in the three tools on a Mac: `merge-work` stopped on a file that
  appeared after its first check, and merged and cleaned up once the file was gone. The git state on the
  Mac confirms both. Each ran the blocks on their own, by its own account. One run per tool.
- Tried by the user, who reported the result, on a Mac: `maintenance` and `project-setup` showed the
  whole text of the Code Review Rules before approval, in each of the three tools. One run each.
- Tried by the user, who reported the result, in the three tools on a Mac: `start-session` asked first when
  the marker named another agent, and wrote its own marker only after the answer. The files on the Mac
  confirm both. One run per tool. Claude Code added three read-only commands to the call with the marker.
- Tried by the user, who reported the result, in Claude Code on a Mac: after `/start-session fix the login
  bug`, it ran all five blocks as written, by its own account. One run.
- Tried by the user, who reported the result, in Claude Code on a Mac: `merge-work` with extra words after
  its name merged and removed the finished task, and left the unfinished one with its uncommitted
  file. It shortened no block, by its own account. The user's git output confirms the end state. One run.
- Not verified: `start-session` with this rule in Codex and Antigravity, and `merge-work` with a task that
  it must keep.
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
- Not verified: that Codex and Antigravity write the approved Code Review Rules correctly. The trial
  stopped at the preview.
- Not verified: the shorter rules on Windows. The trial did not cover them.
- Not verified: the last wording of the global rule about forks in Claude Code and Antigravity. They passed with
  the wording before it, and only Codex was tried again.
- Not verified: a real pull request on GitHub, and `gh pr checkout`. The trial used a local remote.
- Not verified: the new `docs/SECURITY.md` line in `project-setup`. Nobody has run it since.
- Tried by the user, who reported the result, in Antigravity on a Mac: in its sandbox, the task list said
  `cannot read`, and it ran the block again outside the sandbox. By its own account, one run.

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
1. `skills/merge-work/SKILL.md`, step 7: in the trial, Claude Code asked for the approval of the cleanup
   together with the merge. Decide whether the skill should allow that or forbid it.
