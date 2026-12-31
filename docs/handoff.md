---
updated: 2026-12-30 19:30
last_agent: Claude Code
status: in progress
branch: main
commit: 7b53d0f
---

# Handoff

## Current objective
Say in the README and the guide what `uninstall.sh` does with the reminder hook.

## Done this session
- `README.md`, "Install options": `uninstall.sh` also removes the hook. A `hooks.json` with other hooks is left as it is.
- `docs/guide.md`, "A reminder before an agent stops": how `uninstall.sh` removes it.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2), 168 passed. zsh was not available here.
- Verified: in a temporary HOME, `uninstall.sh` removed our own `hooks.json` with a backup. It left a Codex file that also
  had another hook unchanged, and named the entry to remove. `install.sh codex` left an existing file unchanged too.
- Not verified: the reminder in a chat window.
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
