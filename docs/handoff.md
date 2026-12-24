---
updated: 2026-12-23 20:15
last_agent: Claude Code
status: wrapped up
branch: claude/project-thread-2cu0j8
commit: ead1843
---

# Handoff

## Current objective
Let Windows users install from PowerShell or CMD, through Git Bash.

## Done this session
- `install.cmd`, `uninstall.cmd`, `lib/git-bash.cmd`: find Git Bash and run the scripts.
  See `docs/decisions/2026-12-23-windows-through-git-bash.md`.
- `.gitattributes`: LF for everything except the `.cmd` files.
- `global-rules.md`: how an agent runs the skill commands on Windows.
- `skills/start-session/SKILL.md`: handoffs with CRLF are read correctly, and a worktree that
  git cannot read shows `unknown uncommitted`, not 0.
- `tests/run.sh`, `.github/workflows/ci.yml`: Windows tests and the job `test-windows`.
- `README.md`, `CHANGELOG.md`, `AGENTS.md`, `docs/ideas.md`: updated to match.
- Trial on Windows 10 with Codex and Antigravity: passed. See `docs/devlog/2026-12-23.md`.

## Modified / uncommitted files
None.

## Test/build status
- `tests/run.sh` on Linux (bash 5.2, without zsh): 128 passed, 0 failed. The six
  `test_windows_` tests do nothing there.
- ShellCheck: no findings in this change.

## Blockers and known issues
- Not tried: Claude Code on Windows, any of the three tools in WSL, and `merge-work` in
  Antigravity.
- The `unknown uncommitted` line has not been tried with a real agent.
- Not tried: Antigravity's Orchestrator mode, several helpers at the same time, and helpers
  in their own worktree.
- It is not known whether Antigravity's subagents load `AGENTS.md`. The opening text is
  there for helpers that do not.
- New work in the worktree of a merged task still shows as `merged` until its handoff is
  updated. The number of uncommitted files is shown next to it.

## Next steps
1. Release this as a new minor version (`feat`), unless `git tag` already lists one after
   v1.4.3: date "Unreleased" in `CHANGELOG.md`.
