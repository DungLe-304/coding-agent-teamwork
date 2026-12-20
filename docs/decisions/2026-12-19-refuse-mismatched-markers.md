---
date: 2026-12-19
status: accepted
---

# Refuse to edit a rules file with mismatched markers

## Context
v0.1 removed everything from the BEGIN marker to the END marker. If the user
had deleted the END marker, every rule below BEGIN was removed too.

## Options considered
- Guess where the block ends by comparing it with `global-rules.md`. This fails
  for blocks installed by an older version.
- Append a fresh block and ignore the broken one. This leaves duplicate rules.
- Leave the file alone, explain the problem, and exit with an error.

## Decision
Leave the file alone and report it. Other files and tools are still processed,
and the script exits with status 1.

## Reasoning
Keeping the user's own rules matters more than finishing the install. Only the
user knows which lines are theirs.

## Consequences
The user has to repair the markers by hand once, then re-run the script.
