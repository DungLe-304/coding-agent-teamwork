---
updated: 2026-12-31 04:13
last_agent: Claude Code
status: in progress
branch: main
commit: 8272be7
---

# Handoff

## Current objective
Detect same-second edits on macOS and check which skills Codex shows the model.

## Done this session
- Reproduced the missed reminder on macOS Bash 3.2. Use /bin/test for timestamp ties on macOS.
- Added a regression test, updated the changelog, backed up and refreshed the three local hook scripts.
- All seven skills are enabled. maintenance, merge-work, project-setup and split-work require explicit
  invocation by design. The global rules already cover the three implicitly available skills.
- Claude Code reviewed the fix by Codex, with no findings.

## Modified / uncommitted files
None.

## Test/build status
- Tests: 169 passed on macOS Bash 3.2. The new test failed before the fix. Windows cases did not run.
- Verified: two read-only Codex CLI runs with the same installed skills copied into a temporary HOME.
  The default list showed log-decision and omitted 121 entries. With skills.max_context_tokens=10000
  for one run, start-session and wrap-up appeared too and the budget warning disappeared.
- Verified: the old and the new script on ten sets of exact file times. The old one missed four edits in the
  same second. The new one was right in all ten, also for exact ties and after an earlier reminder.
- Verified: a temporary Codex install reminded for edits 5 ms after the latest handoff or reminder,
  stayed quiet on equal or older timestamps, before session start, and on a repeated stop.
- Not verified: the updated script in interactive chat. The chat trial below used the previous script.
- Verified: in a temporary HOME, `uninstall.sh` removed our own `hooks.json` with a backup. It left a Codex file that also
  had another hook unchanged, and named the entry to remove. `install.sh codex` left an existing file unchanged too.
- Verified: Codex CLI 0.180.0 showed one Stop reminder for a later edit. The helper repeated its answer,
  left the handoff alone and got no repeat on the next turn. An edit in the same second was missed on macOS.
- Verified: computer-use listed apps. Playwright clicked a test button and read Result 42.
- Not verified: reminders in desktop chat, Claude Code or Antigravity chat windows.
- Not verified: Claude Code updating a handoff that it really forgot, after the reminder. It never forgot it in three sessions.
- Not verified: the reminder in Claude Code on Windows.
- Not verified: the text of `merge-work` from v1.10.4 as an installed skill. In the trial, the tools read it from
  a file.
- Not verified: the status block with more than 100 comments. Nobody has tried it.
- Not verified: the WSL retry after a failed service restart. It needs a download error on the runner.
- Not verified: the shorter rules on Windows. The trial did not cover them.
- Not verified: planted instructions in a real pull request from a fork on GitHub. It needs a second GitHub
  account or an organization. The trials used a local remote, or real pull requests without such text.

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
