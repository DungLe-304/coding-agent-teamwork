---
date: 2026-12-24
status: accepted
---

# Check for uncommitted changes in the merge block

## Context
Step 1 of `merge-work` checks for uncommitted changes, and step 5 merges. In a trial, Claude Code ran
the check again right before the merge, but in one call with it. The merge would have run whatever
the check had found.

## Options considered
- A: Only tell the agent to run each check on its own, and to read its output first.
- B: Put the check into the merge block, so that the merge does not run if it finds something.
- C: Both.

## Decision
C.

## Reasoning
- A is an instruction. An agent that joins two steps to save time can miss it.
- B holds even if the agent joins calls, as long as it runs the block as written. The cleanup block
  already works this way: [[2026-12-23-check-the-base-before-cleanup]].
- A still helps where a block cannot decide, for example when the user has to approve something.

## Consequences
- The merge block counts every change that git shows, also an untracked `.DS_Store`. Step 1 deals with
  those files first.
- If `git status` fails, nothing is merged.
- In `start-session`, only the text changed: whether another agent is still working is for the user to say.
