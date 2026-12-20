---
updated: 2026-12-20 01:29
last_agent: Claude Code
status: in progress
branch: retired-skills
commit: 02e233b
---

# Handoff

## Current objective
Get the `retired-skills` branch reviewed and merged. It moves retired skill folders
to backup, fixes the wrap-up handoff, and adds the three-agent demo to the README.

## Done this session
- `skills/wrap-up/SKILL.md` and the Session protocol (`AGENTS.md`,
  `examples/demo-project/AGENTS.md`, `skills/project-setup/SKILL.md`): wrap-up
  describes the repo as it will be after the suggested commit.
- `personal-rules.example.md`: the English rule replaces the general one.
- `tests/run.sh`: `test_wrap_up_describes_the_state_after_the_commit`, and a new
  assertion in `test_language_rule_is_neutral_unless_set_in_personal_rules`.
- `README.md`, section "A real handoff", with `docs/assets/handoff-demo.gif`.
  It says that chat sync between Claude and Codex was on, which the user confirmed.
- `docs/ideas.md`: test a session cut off mid-edit.

## Modified / uncommitted files
None.

## Test/build status
- `/bin/bash tests/run.sh`: 68 passed, 0 failed (bash 3.2.57).
- ShellCheck is not installed on this machine. ShellCheck and Linux are pending CI.

## Blockers and known issues
- The skills installed on this machine still have the old wrap-up text.

## Next steps
1. Push `retired-skills`, open a pull request into `main`, and wait for CI. If CI
   fails, stop and show the user.
2. If CI passes, merge with a merge commit, not squash or rebase, and check that the
   README links to `72f1a34` and `8ebe281` work.
3. Prepare v1.1.1: date the changelog, update this file and the devlog, and show the
   user the release notes.
4. Only after the user's OK: tag and publish v1.1.1, and run `./install.sh` on this
   machine.
