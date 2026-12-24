---
updated: 2026-12-24 22:35
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-4lxnsn
commit: dbb744f
---

# Handoff

## Current objective
Record what the trial of the review rules in `project-setup` and `maintenance` showed.

## Done this session
- Recorded the trial of `maintenance` and `project-setup` with the Code Review Rules, in the README,
  `CHANGELOG.md`, and `docs/devlog/2026-12-24.md`. No skill changed.
- `README.md`: the introduction lists reviews, and says that the tools share rules and skills.
- `.github/workflows/ci.yml`: a failed restart of the WSL service no longer stops the retries of the
  WSL install.

## Modified / uncommitted files
None.

## Test/build status
- Tests: `tests/run.sh` on Linux (Bash 5.2, without zsh), 147 passed. ShellCheck is clean.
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
1. `skills/project-setup/SKILL.md`, "The Code Review Rules section": ask for the whole text in the
   preview. In both trials, the agent described the two standard points instead of showing them. The
   files were right, so this can wait for the next version. `maintenance` points to the same section.
2. Try that step of `maintenance` in Codex and Antigravity.
