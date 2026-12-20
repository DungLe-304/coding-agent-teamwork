---
updated: 2026-12-20 00:04
last_agent: Claude Code
status: wrapped up
branch: main
commit: 77ef004
---

# Handoff

## Current objective
Phase B: a real handoff between Claude Code, Codex, and Antigravity, including an
interrupted session. The shared task is a list of retired skill names, so that
renaming a skill does not leave the old folder behind.

## Done this session
- Released v1.1.0 from `main`:
  https://github.com/DungLe-304/multi-agent-setup/releases/tag/v1.1.0
- One handoff template: `skills/project-setup/templates/handoff.md`
- Milestone updates and `status`: `global-rules.md`, and the Session protocol in
  `skills/project-setup/SKILL.md`, `AGENTS.md`, and the demo
- Stale handoff check: `skills/start-session/SKILL.md`, step 4
- `docs/personal-notes.md` is ignored: `skills/project-setup/SKILL.md`
- English-only rule moved to `personal-rules.example.md`
- Decisions: [[2026-12-19-detect-stale-handoffs]],
  [[2026-12-19-language-rule-is-personal]]

## Modified / uncommitted files
None.

## Test/build status
`/bin/bash tests/run.sh`: 61 passed on macOS bash 3.2 and Ubuntu. ShellCheck is
clean. CI passed on the `v1.1.0` commit.

## Blockers and known issues
- No blockers.
- `install.sh` and `uninstall.sh` only know the skills that are in `skills/` now.
  A renamed skill would leave its old folder in all three tools.

## Next steps
1. **Claude Code:** create the branch `retired-skills` from `main`. In `tests/run.sh`, add failing tests. Use the repo copy in `$RUN`
   (from `new_home`): rename `skills/wrap-up` to `skills/handoff` there after an
   install, and put `wrap-up` in `RETIRED_SKILLS` in the copied `lib/common.sh`.
   - `install.sh` moves the old folder to the backup folder.
   - `uninstall.sh` does the same.
   - With `--dry-run`, neither script changes anything.
   - Both scripts work while `RETIRED_SKILLS` is empty. On bash 3.2, expanding an
     empty array under `set -u` is an error, so run this with `/bin/bash`.
   - No name in `RETIRED_SKILLS` is also a folder in `skills/`.

   Do not implement it. Wrap up and commit on the branch.
2. **Codex**, after the user says "start session": add `RETIRED_SKILLS` (empty) to
   `lib/common.sh`. Use it in `install_skills()` in `install.sh` and in
   `uninstall_skills()` in `uninstall.sh`, with `backup_move()`. Do one script at a
   time and update this handoff after each. The user stops Codex partway, after at
   least one milestone update and without "wrap up".
3. **Antigravity**, after the user says "start session": it must notice
   `status: in progress` and say so. Then it finishes the code, adds the change to
   `CHANGELOG.md` under `[Unreleased]`, and adds a rule to `AGENTS.md`: when you
   rename a skill, add the old name to `RETIRED_SKILLS`. Then wrap up.
4. **Claude Code:** review the branch, run all tests, and record in the devlog what
   worked and what did not. Make a GIF from the user's recording and add it to
   `README.md` with links to the real commits. First check the recording for
   emails, chat history, and other project names. Ask the user before installing
   `ffmpeg`, pushing, or releasing.
5. Small fix to include: in `personal-rules.example.md`, the English rule should say
   that it replaces the general language rule. Otherwise the two contradict each
   other.
