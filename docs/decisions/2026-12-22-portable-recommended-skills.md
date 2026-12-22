---
date: 2026-12-22
status: accepted
---

# List recommended skills by portable name in AGENTS.md

## Context

`project-setup` did not look at which skills fit a project. The three tools can
have different skills installed, and they show them differently:

- Claude Code and Codex prefix plugin skills (`plugin:skill`). The same skill can
  be installed without a prefix in another tool.
- Codex 0.179 lists only names and paths by default. Claude Code and Antigravity
  may shorten or drop descriptions when the list is long.
- Skills that only run when called by name are missing from the agent's list in
  Claude Code and Codex.

Claude Code was checked in a session, and Codex with `codex debug prompt-input`.
The Antigravity behavior comes from its documentation.

## Options considered

- **A. Portable list:** the agent uses its own list of installed skills.
  AGENTS.md gets names without plugin prefixes, and one rule for missing skills.
- **B. Tool labels:** the agent also searches the other tools' folders and writes
  which tools have each skill.
- **C. One list per tool:** the step runs once in each tool, and each adds its own
  list.

## Decision

Option A. The rule for a missing skill: tell the user once, work without it, and
never install it.

- The agent reads a candidate's SKILL.md when its description is missing or
  shortened.
- A name keeps its plugin prefix if two installed skills share it.
- If nothing fits, the section is left out.
- The five skills of this setup are not listed.
- `maintenance` keeps the section up to date, and offers to add it to projects
  that have none. It points to the step in `project-setup`, and does not propose
  removing a skill only because the current tool lacks it.

## Reasoning

AGENTS.md is committed and shared, but installed skills differ per person and per
machine.

- B was rejected because its labels describe one machine. They are wrong for
  teammates and after any install, and finding them depends on folder paths that
  the tools can change.
- C was rejected because it needs three runs and three approvals, repeats most
  entries, and makes AGENTS.md longer.

The Session protocol already covers when to use the five skills of this setup.

## Consequences

- A skill that only another tool has is not proposed, unless the step is run there.
- Skills that only run when called by name are not proposed in Claude Code and
  Codex.
- `tests/run.sh` checks the instructions, not how good a proposal is. That needs a
  trial on a real project.
