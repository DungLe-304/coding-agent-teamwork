---
date: 2026-12-22
status: accepted
---

# Do not launch agents in parallel mode

## Context

`split-work` creates a folder for each task. Something has to start an agent in it.

## Options considered

- **A. The user opens each folder** in an editor window and types "start session".
- **B. The skill launches the agents,** in the background or in terminals.

## Decision

Option A.

## Reasoning

- Background agents, permission bypass, and a daemon are non-goals of this project: see
  [[project-brief]].
- The user can pick any of the three tools for each task, and sees every permission
  prompt.

## Consequences

- Starting a task takes a few manual steps, which `split-work` lists.
- No new scripts and no dependencies: the skills only contain git commands.
