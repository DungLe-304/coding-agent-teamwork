---
updated: 2026-12-20 01:31
last_agent: Claude Code
status: in progress
branch: main
commit: 54fce20
---

# Handoff

## Current objective
Release v1.1.1, which only contains fixes. It waits for the user's OK.

## Done this session
- `skills/wrap-up/SKILL.md` and the Session protocol (`AGENTS.md`,
  `examples/demo-project/AGENTS.md`, `skills/project-setup/SKILL.md`): wrap-up
  describes the repo as it will be after the suggested commit.
- `personal-rules.example.md`: the English rule replaces the general one.
- `README.md`, section "A real handoff", with `docs/assets/handoff-demo.gif`. It
  says that chat sync between Claude and Codex was on.
- Merged `retired-skills` into `main` with a merge commit (pull request #1,
  `54fce20`). The README links to `72f1a34` and `8ebe281` work.
- `CHANGELOG.md`: dated v1.1.1.

## Modified / uncommitted files
None. The release commit on `main` is local and not pushed.

## Test/build status
- `/bin/bash tests/run.sh`: 68 passed, 0 failed (bash 3.2.57).
- CI passed on pull request #1 and on `main` at `54fce20`: ShellCheck, and the tests
  on Ubuntu and macOS.

## Blockers and known issues
- v1.1.1 is not tagged or published. The user wants to approve the release notes
  first.
- The skills installed on this machine still have the old wrap-up text.

## Next steps
1. Wait for the user's OK on the release notes, the `[1.1.1]` section of
   `CHANGELOG.md`.
2. Push `main`, wait for CI, then tag that commit `v1.1.1` and publish the GitHub
   release with those notes.
3. Run `./install.sh` on this machine to update the installed rules and skills.
4. Wrap up: update this file and add the release to `docs/devlog/2026-12-20.md`.
