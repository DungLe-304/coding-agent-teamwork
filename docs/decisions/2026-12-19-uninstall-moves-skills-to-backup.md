---
date: 2026-12-19
status: accepted
---

# Uninstall moves skills to the backup folder

## Context
Skills are recognized by name only. Names like `maintenance` are generic, so a
user may have their own skill with that name, or may have edited ours.

## Options considered
- Delete the five folders. Simple, but it could destroy someone's work.
- Write a manifest at install time and delete only what it lists. Precise, but
  v0.1 installs have no manifest, and it is one more file to keep in sync.
- Move the folders to the backup directory.

## Decision
Move them to `~/.multi-agent-setup-backups/<timestamp>/`, the same place
`install.sh` uses. A rules file is deleted only if nothing but our block was in
it, and it is backed up first.

## Reasoning
Nothing is lost if the name match is wrong, and no extra state is needed.

## Consequences
- The backup folder stays after uninstall. The user can delete it.
- Uninstall does not put back a skill that install replaced earlier. It is
  still in the older backup.

Related: [[2026-12-19-shared-script-library]]
