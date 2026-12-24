---
updated: 2026-12-23 18:45
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-2cu0j8
commit: 16c94e6
---

# Handoff

## Current objective
Let Windows users install from PowerShell or CMD, through Git Bash.

## Done this session
- `install.cmd`, `uninstall.cmd`, `lib/git-bash.cmd`: find Git Bash and run the scripts.
  See `docs/decisions/2026-12-23-windows-through-git-bash.md`.
- `.gitattributes`: LF for everything except the `.cmd` files.
- `global-rules.md`: how an agent runs the skill commands on Windows.
- `skills/start-session/SKILL.md`: handoffs with CRLF are read correctly.
- `tests/run.sh`, `.github/workflows/ci.yml`: Windows tests and the job `test-windows`.
- `README.md`, `CHANGELOG.md`, `AGENTS.md`, `docs/ideas.md`: updated to match.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2, without zsh): 127 passed, 0 failed. The six
  `test_windows_` tests do nothing there.
- ShellCheck: no findings in this change.

## Blockers and known issues
- No agent has tried the skills on Windows yet, in Git Bash or in WSL.
- An agent's sandbox on Windows may block Git Bash. This is untested.
- Only Claude Code has run `merge-work` in a trial, not Codex or Antigravity.
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it.

## Next steps
1. Try the skills on a Windows computer with Codex and Antigravity, on a sample repo, before
   this is merged. Fix what fails, then update "Windows" and "Limitations" in `README.md`.
