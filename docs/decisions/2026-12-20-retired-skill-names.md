---
date: 2026-12-20
status: accepted
---

# Track retired skill names in the shared script library

## Context

Both setup scripts discover current skills from the repository. Once a skill
is renamed, its old name disappears from that list, leaving the old folder
in existing installations.

## Options considered

- Maintain a list of retired names in the shared script library.
- Record installed skill names in a manifest on each machine.

## Decision

Keep retired names in `RETIRED_SKILLS` in `lib/common.sh`. Both scripts use
the same backup and dry-run reporting logic. The installer processes retired
names after installing the current skills.

## Reasoning

An explicit list works with installations from earlier releases. Moving
folders to backup preserves any local edits. Installing current skills first
preserves the old folders if copying a replacement fails.

## Consequences

Each rename requires adding the old name to the list. Keep names on the list
while users may still upgrade from versions that installed those folders.
