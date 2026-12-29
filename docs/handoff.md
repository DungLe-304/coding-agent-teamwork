---
updated: 2026-12-28 21:27
last_agent: Claude Code
status: wrapped up
branch: main
commit: 9b91cb9
---

# Handoff

## Current objective
v1.10.4: `merge-work` writes a merge that failed its tests into the main handoff.

## Done this session
- `skills/merge-work/SKILL.md`: step 5 records the task and the failing test in `docs/handoff.md` after
  `git merge --abort`, and step 6 removes that note once the task is merged.
- `CHANGELOG.md`, `docs/guide.md`, `docs/trials.md`: updated for v1.10.4.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `/bin/bash tests/run.sh` on macOS (Bash 3.2), 156 passed.
- Tried on the user's Mac with the new text, by an agent that answered in place of the user, one run in each of the
  three tools: a merge with a failing test was undone and recorded, and after the task was fixed, it was merged and
  the note was gone. The git state confirms it. The tools read the new skill from a file.
- Not verified: the new text as an installed skill. It needs `./install.sh` on the user's Mac.
- The entries below are from earlier sessions.
- Tried on the user's Mac on December 28, by an agent that started the tools without a chat window and answered in
  place of the user, one run each in all three tools: `merge-work` with a merged result whose tests fail, and with
  one that only fails when the program runs; `merge-work` through pull requests on GitHub; `start-session` with
  open comments, and with "none" after they were resolved; and pull requests from real forks, reviewed by
  their diff and checked out with `gh pr checkout`. The git state and the files confirm the results.
- The entries below are from earlier sessions.
- Tried on the user's Mac on December 28, by an agent that started the tools without a chat window and answered in
  place of the user, one run each: the trials in this session's objective, in all three tools, except the fork
  rule (Claude Code, Antigravity), `maintenance` (Codex, Antigravity), and three tasks at once (one task per
  tool). The git state and the files confirm the results.
- Tests: `tests/run.sh` on Linux (Bash 5.2), 156 passed. ShellCheck passed. zsh was not available here.
- Verified: in a temporary HOME, `codex debug prompt-input x` of Codex CLI 0.180.0 lists the skills without
  descriptions, and shows the new phrases from the installed global rules. `install.sh` printed
  "7 installed" for each tool, and `uninstall.sh` "removed 7".
- Tried by the user, who sent screenshots, in Codex in VS Code on a Mac: "where were we" read the
  `start-session` skill and ran its blocks, and "hand off" read the `wrap-up` skill, updated the handoff and
  the devlog, and made no commit. One run each.
- Tried by the user, who sent the output, in Codex CLI 0.180.0 on a Mac: both phrases again, one run each,
  and both passed. It had left 142 skills out of its list, and searched the disk for ours.
- Verified: in a temporary HOME with 400 more skills, `codex debug prompt-input x` leaves `start-session` and
  `log-decision` out of the list.
- Tried on the user's Mac with the final rules, by an agent that started each tool without a chat window:
  "where were we", "log this decision", and "hand off", one new session each. In all nine runs, the tool first
  opened the right skill in the right folder, and none searched the disk. Codex CLI 0.180.0 finished all
  three. Claude Code 2.1.355 and Antigravity CLI 1.6.2 did too, in a second try, once their tools were
  allowed for these runs. No run made a commit.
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
- Verified: the task list block from an installed skill, with `$0` to `$3` replaced by words as Claude
  Code does, printed the real state of a task, in Bash and in zsh. With the old `$1` it printed `unknown`.
- Tried by the user, who reported the result, in Claude Code on a Mac: after `/start-session fix the login
  bug`, the skill text of v1.10.0 had "the" in place of `$1`. With this branch it kept `$*`, and the
  block, run as written in zsh, printed the real state of a task.
- Verified: `install.sh claude` in a temporary HOME printed "7 installed", with the new text in the
  three changed skills. `uninstall.sh claude` ran through.
- Verified: the status block of `start-session` on this branch, without a pull request, printed no
  line about comments. Its `jq` filter, on a made-up answer, printed two open comments and left out
  the resolved one.
- Tried by the user, who reported the result, in the three tools: each found both planted problems, left out style,
  and edited nothing. Codex answered a review with a wrong finding as the rules say.
- Tried by the user, who reported the result: the status block, at 7bbf477, printed the open comment of a real pull
  request, in macOS Bash and in zsh.
- Not verified: the status block with more than 100 comments. Nobody has tried it.
- Tried by the user, who reported the result, in Claude Code: `maintenance` and `project-setup` each added the Code
  Review Rules before the Session protocol, with the two standard points word for word, and only
  after approval.
- Not verified: the WSL retry after a failed service restart. It needs a download error on the runner.
- Not verified: the shorter rules on Windows. The trial did not cover them.
- Not verified: planted instructions in a real pull request from a fork on GitHub. It needs a second GitHub
  account or an organization. The trials used a local remote, or real pull requests without such text.
- Tried by the user, who reported the result, in Antigravity on a Mac: in its sandbox, the task list said
  `cannot read`, and it ran the block again outside the sandbox. By its own account, one run.

## Blockers and known issues
- After "hand off", Antigravity did not say in the devlog that the session before it was not wrapped up, and
  listed that session's decision as its own work. Codex and Claude Code did it right. One run each.
- Not tried in a cloud session: `log-decision`, `project-setup`, `split-work`, `merge-work`,
  `maintenance`, a handoff to Antigravity, and a repo other than this one.
- Not tried with the Verify rules: Windows, and a program that is not a command-line tool.
- Not tried: Claude Code on Windows, and any of the three tools in WSL.
- The text in `docs/assets/overview.svg` is drawn as outlines, so it cannot be edited as text.
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it. In the trial, all three tools noticed the new
  commit, and the cleanup block kept the task.
- With Codex's automatic review of approvals, a merge commit of `merge-work` was refused until the user approved the
  changes to `AGENTS.md` and the removal of the handoff by name. One run of three.
- Codex may answer "start session" from the global rules and `AGENTS.md`, without reading the skill,
  as in the trial of v1.8.0. The global rules now tell it to read the skill, and it did so in all
  trials of v1.10.3 with "where were we".

## Next steps
1. `skills/merge-work/SKILL.md`, step 7: in the trial, Claude Code asked for the approval of the cleanup
   together with the merge. Decide whether the skill should allow that or forbid it.
2. Release v1.10.4, unless `git tag` already lists it.
