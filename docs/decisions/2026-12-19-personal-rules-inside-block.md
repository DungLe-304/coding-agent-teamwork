---
date: 2026-12-19
status: accepted
---

# Personal rules go inside the managed block

## Context
Users want rules of their own (a language preference, for example) in every
tool without editing `global-rules.md`, which would conflict on `git pull`.

## Options considered
- Append personal rules after the END marker. A re-run could not tell them from
  rules the user typed by hand, so it would duplicate or keep stale copies.
- A second pair of markers for personal rules. It works, but adds another
  format to maintain and more ways to break a file.
- Put them inside the existing block, after the global rules.

## Decision
`install.sh` builds the block from `global-rules.md` plus `personal-rules.md`
if that file exists. It writes the marker lines itself, so `global-rules.md` no
longer contains them.

## Reasoning
Re-runs refresh personal rules and uninstall removes them with no extra code.
The marker text is unchanged, so v0.1 installs upgrade cleanly. Personal rules
come last so that they read as refinements of the global ones.

## Consequences
- `personal-rules.md` must not contain the marker lines; `install.sh` checks.
- Copying `global-rules.md` by hand no longer includes the markers, so a later
  install would not recognize that copy.

Related: [[2026-12-19-refuse-mismatched-markers]]
