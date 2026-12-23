---
date: 2026-12-23
status: accepted
---

# Keep a user's skill that has the name of ours

## Context
The scripts matched skills by folder name only. A user's own `maintenance` skill was
replaced by `install.sh` and removed by `uninstall.sh`. A copy went to the backup folder,
but the output did not name the skill. Skills that are already installed carry no mark.

## Options considered
- Keep replacing it, and only print its name. The user's skill still stops working.
- Put a marker in each installed skill. Clear from now on, but copies from earlier versions
  have none, so a second check would be needed for them.
- Write a manifest at install time. It has the same gap, and it is one more file in the
  user's home to keep in sync.
- Recognize our skills by their `description` line, from a list of every description we
  have shipped.

## Decision
Use the description list, `lib/skill-descriptions.txt`. A folder that is not recognized is
kept, and the script names it.

## Reasoning
- One check covers old and new installs. Every commit up to v1.4.2 used the same
  description for each skill, so the list starts with one line per skill.
- Our descriptions are long and specific, so a user's skill does not have the same one by
  accident.
- An edited copy of our skill keeps its description, so it is still updated, with a backup.

## Consequences
- A changed description must be added to the list, and the old line kept. A test fails if
  the current one is missing.
- If the user edited the description of our skill, it counts as theirs and is not updated.
  The script says so on every run.
- While a user's skill holds the name, ours is not installed for that tool.
- This does not bring back a skill that an earlier version replaced.

Related: [[2026-12-19-uninstall-moves-skills-to-backup]], [[2026-12-20-retired-skill-names]]
