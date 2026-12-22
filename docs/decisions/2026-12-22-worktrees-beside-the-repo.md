---
date: 2026-12-22
status: accepted
---

# Put task worktrees beside the repo

## Context

Each parallel task needs its own folder.

## Options considered

- **A. Beside the repo,** in `../<repo>-worktrees/<name>`.
- **B. Inside the repo,** in an ignored folder.

## Decision

Option A.

## Reasoning

Claude Code also loads `CLAUDE.md` from parent folders. In a worktree inside the repo, it
could load the rules twice.

## Consequences

- The user opens a folder outside the repo, and the tool may ask whether to trust it.
- `git worktree remove` deletes ignored files such as `.env` without asking, so
  `merge-work` lists them first.
- In Codex's workspace-write sandbox, the git directory of a worktree is read-only.
  Creating worktrees and committing can need approval.
- Antigravity users reported that its agent stops responding in a worktree if
  `extensions.worktreeConfig` is `true`. `split-work` warns about it and never sets it.
- Related: [[2026-12-22-one-handoff-per-task]]
