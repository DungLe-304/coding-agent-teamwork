---
date: 2026-12-22
status: accepted
---

# The main agent owns the handoff

## Context

A session can delegate work to a helper: a subagent, or another tool, such as Codex called
from Claude Code. Any of the three tools can be on either side. Nothing in v1.3 mentioned
helpers. A helper that loads the rules could take itself for a new session, stop to ask
about the marker that its own main agent wrote, or overwrite the handoff.

## Options considered

- **A. Let helpers update the handoff.**
- **B. A marker file for helpers.**
- **C. Rules plus an opening text.** The rules say who is a helper and what it leaves
  alone. The main agent also puts the important ones at the start of the task text.

## Decision

Option C. Only the main agent writes the handoff, devlog, and decision notes. A helper does
its task and reports back.

## Reasoning

- With A, a helper can overwrite the handoff while the main agent is using it.
- With B, a marker file cannot tell a helper from a second session in the same folder.
- A helper may see the rules, only its task text, or both, so the important rules are in
  both places.

## Consequences

- These are instructions, not a lock. A helper that sees neither the rules nor the opening
  text cannot follow them.
- The opening text is in `global-rules.md`, the Session protocol, and `README.md`. A test
  checks that it is the same in all three.
- The setup still starts no agents: [[2026-12-22-do-not-launch-agents]] stays accepted.
- Tried with real helpers on 2026-12-22: all nine combinations of main agent and helper
  passed, in one run each, on one small repo. Orchestrator mode, several helpers at the same
  time, and helpers in their own worktree were not tried. Details: [[2026-12-22]].
