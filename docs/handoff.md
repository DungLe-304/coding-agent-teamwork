---
updated: 2026-12-20 00:00
last_agent: Claude Code
status: in progress
branch: v1.1
commit: 452a60c
---

# Handoff

## Current objective
Release v1.1.0 from the `v1.1` branch, then do a real handoff between the three
agents (phase B).

## Done this session
- One handoff template: `skills/project-setup/templates/handoff.md`
- Milestone updates and `status`: `global-rules.md`, Session protocol in
  `skills/project-setup/SKILL.md`, `AGENTS.md`, and the demo
- Stale handoff check: `skills/start-session/SKILL.md`, step 4
- `docs/personal-notes.md` is ignored: `skills/project-setup/SKILL.md`
- English-only rule moved to `personal-rules.example.md`
- Decisions: [[2026-12-19-detect-stale-handoffs]],
  [[2026-12-19-language-rule-is-personal]]

## Modified / uncommitted files
None.

## Test/build status
`/bin/bash tests/run.sh`: 61 passed on macOS bash 3.2 and Ubuntu 24.04.
ShellCheck is clean.

## Blockers and known issues
- Waiting for the user's OK before pushing, releasing, or installing v1.1.0.

## Next steps
1. After the OK: date the `[Unreleased]` section in `CHANGELOG.md` as 1.1.0,
   write the devlog, merge `v1.1` into `main`, push, wait for CI, tag, release.
2. On the user's Mac: create `personal-rules.md` with the English rule, then run
   `./install.sh`.
3. Phase B, on a `retired-skills` branch. Goal: when a skill is renamed, install
   and uninstall also remove the folder with the old name.
   - Claude Code writes failing tests in `tests/run.sh`: a renamed skill is moved
     to the backup folder by both scripts, and both scripts work while
     `RETIRED_SKILLS` is empty (on bash 3.2, expanding an empty array fails under
     `set -u`). Then wrap up.
   - Codex adds `RETIRED_SKILLS` to `lib/common.sh` and uses it in `install.sh`
     and `uninstall.sh` with `backup_move()`. The user stops it partway, after at
     least one milestone update and without "wrap up".
   - Antigravity runs "start session", must notice `status: in progress`,
     finishes the code, and updates `CHANGELOG.md` and `AGENTS.md`.
   - Claude Code reviews, makes a GIF from the recording, and adds it to the README.
