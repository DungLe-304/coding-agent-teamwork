---
updated: 2026-12-20 01:25
last_agent: Claude Code
status: wrapped up
branch: retired-skills
commit: 90779e6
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
- `docs/ideas.md`: test a session cut off mid-edit.

## Modified / uncommitted files
None.

## Test/build status
- `/bin/bash tests/run.sh`: 68 passed, 0 failed (bash 3.2.57).
- ShellCheck is not installed on this machine. ShellCheck and Linux are pending CI.

## Blockers and known issues
- The branch is not pushed. The README links to `72f1a34` and `8ebe281` do not work
  until it is.
- The skills installed on this machine still have the old wrap-up text.

## Next steps
1. Ask the user whether chat sync between Claude and Codex was on during the demo.
   If it was, say so in `README.md`, in the paragraph below the list in "A real
   handoff".
2. After the user has approved the diff of `main..retired-skills`, push the branch
   and open a pull request. Check that ShellCheck and the Linux tests pass in CI.
3. Merge without squashing or rebasing, so that the two linked commits stay in the
   history of `main`.
4. Ask the user to run `./install.sh` to update the installed skills.
