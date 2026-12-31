---
updated: 2026-12-31 04:27
last_agent: Claude Code
status: wrapped up
branch: main
commit: 6783a03
---

# Handoff

## Current objective
Prepare v1.11.1, which only fixes the missed handoff reminder on macOS.

## Done this session
- `CHANGELOG.md`: the fix is now under 1.11.1.
- `docs/trials.md`, "The reminder before an agent stops": Codex's two trials in a real Codex CLI chat window.
- `docs/devlog/2026-12-31.md`: also covers the two sessions before this one, which had no entry.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2), 169 passed. The macOS test, the Windows cases, and zsh did nothing here.
- Verified: in a temporary HOME, `install.sh claude` installed 7 skills with the new `remind-handoff.sh`, and `uninstall.sh claude` removed them.
- Not verified: the macOS fix by this session, which ran on Linux. Codex tried it on a Mac, see the devlog.
- Not verified: the reminder in the chat windows of Claude Code, Antigravity, and the Codex desktop app.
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
2. Release v1.11.1, unless `git tag` already lists it: tag the commit that contains this handoff.
