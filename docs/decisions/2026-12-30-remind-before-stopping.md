---
date: 2026-12-30
status: accepted
---

# Remind the agent of the handoff with a hook

## Context
Agents are told to update the handoff after each finished step. Nothing checks it, and in trials it was
sometimes left out. All three tools can run a script when an agent is about to stop.

## Options considered
- A: Repeat the rule in more places.
- B: A hook that does not let the agent stop until the handoff is updated.
- C: A hook that reminds the agent once.

## Decision
C.

## Reasoning
- A costs tokens in every session, and a long session can still forget it.
- B would trap an agent that only asked a question, or that may not edit files.
- An earlier hook, against forced deletions, blocked commands, and the user did not want it. This one blocks nothing.
- Claude Code reads the hook from the `start-session` skill, so `settings.json` stays untouched. Codex and
  Antigravity have no such place, so they get a `hooks.json`, only if there is none: Bash cannot merge JSON safely.
- The script compares file times. Changes from before the session marker, or from before the last reminder, do not count.

## Consequences
- A reminder costs one more turn. Without a chat window, the last message of that turn replaces the answer, so
  the text asks the agent to repeat its answer. It asks this always: in a trial, Codex ignored the request when it
  only applied to runs without a chat window. In a chat window, the answer then shows twice.
- Codex skips the hook until the user approves it. Changing `hooks/codex.json` means that they must approve it again.
- An agent that commits without updating the handoff is not reminded. `start-session` warns about that later.
