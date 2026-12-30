---
updated: 2026-12-30 04:35
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-bw1rx2
commit: e837d0a
---

# Handoff

## Current objective
v1.11.0: a short handoff, and a hook that reminds an agent to update it before it stops.

## Done this session
- `skills/wrap-up/SKILL.md`: do not copy the `Tests` and `Verified` entries of earlier sessions.
- `skills/start-session/SKILL.md`: the first block prints a NOTE for a handoff of more than 8,000 bytes.
- The three copies of the handoff template, `tests/run.sh`, `CHANGELOG.md`, `docs/guide.md`: updated to match.
- `docs/handoff.md`: old results removed. See the devlog of today.
- `skills/start-session/remind-handoff.sh`, `skills/start-session/SKILL.md` (frontmatter), `hooks/`: the reminder.
- `install.sh`, `uninstall.sh`, `lib/common.sh`: install and remove the hook files of Codex and Antigravity.
- `tests/run.sh`, `.github/workflows/ci.yml`, `AGENTS.md`, `README.md`, `docs/`: tests, lint, and descriptions of it.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2), 167 passed. ShellCheck passed. zsh was not available here.
- Verified: the first block of `start-session`, from a skill installed in a temporary HOME, printed "the handoff is
  long (9416 bytes)" for the old handoff of this repo, and nothing for the new one.
- Verified: Claude Code 2.1.358 (`claude -p "/start-session"`) and Codex CLI 0.180.0 (`codex exec`), installed in a
  temporary HOME, with a simulated model: both sent the reminder to the model once and then stopped.
- Not verified: the reminder in Antigravity, and what a real model does with it in all three tools.
- Not verified: the reminder in Claude Code on Windows.
- Not verified: the text of `merge-work` from v1.10.4 as an installed skill. In the trial, the tools read it from
  a file.
- Not verified: the status block with more than 100 comments. Nobody has tried it.
- Not verified: the WSL retry after a failed service restart. It needs a download error on the runner.
- Not verified: the shorter rules on Windows. The trial did not cover them.
- Not verified: planted instructions in a real pull request from a fork on GitHub. It needs a second GitHub
  account or an organization. The trials used a local remote, or real pull requests without such text.
- Not verified: whether an agent that wraps up leaves out the old results. It needs a real session in each tool,
  after `./install.sh` on the user's Mac.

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
1. Try the branch on the user's Mac in the three tools: change a file, stop without updating the handoff, and check
   that the reminder comes once and the handoff is updated. Also try "wrap up" with old results in the handoff.
2. Then record the result in `docs/trials.md`, and release both changes as v1.11.0, unless `git tag` already lists it.
3. `skills/merge-work/SKILL.md`, step 7: in the trial, Claude Code asked for the approval of the cleanup
   together with the merge. Decide whether the skill should allow that or forbid it.
