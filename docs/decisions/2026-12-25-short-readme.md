---
date: 2026-12-25
status: accepted
---

# Keep the README short, and the details in a guide

## Context
Each release added its details and trial results to the README, up to 575 lines. The user asked for a
short README that is easy to understand, still covers every point, and draws readers in.

## Options considered
- Shorten the README and delete the rest. Rejected: people who use worktrees, helpers, or Windows need
  the steps and warnings, and the trial results show how far the claims go.
- Keep everything in the README, in collapsed sections. Rejected: the file stays long to maintain.
- Move the details to `docs/guide.md`, and the trial results to `docs/trials.md`.

## Decision
The last one. The README keeps the problem, the install, the five ways of working, the skills, and the
limits that matter before you use the setup.

## Reasoning
A new reader wants to know what it does and how to start. The rest matters once they use it.

## Consequences
- New details and trial results go into the guide and the trials page, with at most a line in the README.
- Links to sections of the old README, such as `#windows-experimental`, open the README at the top.
