---
updated: 2026-12-20 00:13
last_agent: Claude Code
status: wrapped up
branch: retired-skills
commit: adeeda4
---

# Handoff

## Current objective
Add a list of retired skill names, `RETIRED_SKILLS`, so that renaming a skill does
not leave the old folder behind in the tools' skills directories.

## Done this session
- `tests/run.sh`, section "retired skills": six tests and the helper
  `rename_wrap_up`. After an install, the helper renames `skills/wrap-up` to
  `skills/handoff` in the test's repo copy and appends `RETIRED_SKILLS=(wrap-up)`
  to the copied `lib/common.sh`.

## Modified / uncommitted files
None.

## Test/build status
- `/bin/bash tests/run.sh` on macOS bash 3.2: 62 passed, 5 failed. The failures are
  expected, because `RETIRED_SKILLS` is not implemented yet:
  - `test_install_moves_retired_skills_to_backup`
  - `test_uninstall_moves_retired_skills_to_backup`
  - `test_dry_run_install_reports_retired_skills`
  - `test_dry_run_uninstall_reports_retired_skills`
  - `test_retired_skills_are_not_current_skills`
- `test_scripts_work_without_retired_skills` passes already. It guards against
  expanding an empty array under `set -u`, which is an error on bash 3.2.
- ShellCheck was not run on the new tests: it is not installed on this machine.

## Blockers and known issues
- No blockers.
- `install.sh` and `uninstall.sh` only know the skills that are in `skills/` now.
  A renamed skill leaves its old folder in all three tools until this is done.
- Separate from this feature: in `personal-rules.example.md`, the English rule does
  not say that it replaces the general language rule, so the two contradict each
  other.

## Next steps
1. `lib/common.sh`: define `RETIRED_SKILLS=()` near `TOOLS`, with a comment that it
   holds the old names of renamed skills. It stays empty for now, since no skill has
   been renamed.
2. `install.sh`, `install_skills()`: move every folder in the target skills dir whose
   name is in `RETIRED_SKILLS` to the backup folder with `backup_move()`. Print its
   path with `report()`, so that `--dry-run` shows it too.
3. `uninstall.sh`, `uninstall_skills()`: do the same, and make sure that `changed=1`
   is set when only a retired skill was removed.
4. Expand the array as `${RETIRED_SKILLS[@]+"${RETIRED_SKILLS[@]}"}`, which is safe
   when it is empty on bash 3.2. Run `/bin/bash tests/run.sh`: all 67 tests should
   pass. Run ShellCheck if it is available.
5. `CHANGELOG.md`: describe the change under `[Unreleased]`.
6. `AGENTS.md`, "Conventions & hard constraints": add a rule that when you rename a
   skill, you add its old name to `RETIRED_SKILLS` in `lib/common.sh`.
