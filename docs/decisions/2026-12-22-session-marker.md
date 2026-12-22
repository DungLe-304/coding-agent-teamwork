---
date: 2026-12-22
status: accepted
---

# Warn about a second agent with a marker file

## Context

Nothing warned the user when a second agent started in a folder where another one was
working, until the first agent had updated the handoff.

## Options considered

- **A. A small untracked marker,** `docs/.session/active`, which `start-session` writes
  and `wrap-up` empties.
- **B. A marker inside `.git`.**
- **C. Set the handoff to `in progress` at every start.**

## Decision

Option A. It is a warning only and never blocks. A marker older than 8 hours is ignored.

## Reasoning

- B was rejected because Codex can have read-only access to `.git`.
- C was rejected because it leaves a changed file behind, even in a session that only
  answers questions.

## Consequences

- The folder contains its own `.gitignore`, so it never shows up in `git status`, and
  projects need no new ignore line. Each worktree has its own marker.
- It cannot see an agent that skips the session-start check.
- A session that is cut off causes one question at the next start, for up to 8 hours.
- A session that runs longer than 8 hours is no longer noticed.
