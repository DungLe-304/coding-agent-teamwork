---
updated: 2026-12-19 23:33
last_agent: Claude Code
---

# Handoff

## Current objective
None open. v1.0.0 is released from `main`:
https://github.com/DungLe-304/multi-agent-setup/releases/tag/v1.0.0

## Done this session
- `install.sh`, `lib/common.sh`: safe re-runs, personal rules, `--dry-run`
- `uninstall.sh`: new
- `global-rules.md`: markers moved into `install.sh`, GEMINI.md reason corrected
- `personal-rules.example.md`: new
- `tests/run.sh`: 34 tests, each in a temporary HOME
- `.github/workflows/ci.yml`: ShellCheck, and tests on Linux and macOS
- `README.md`, `LICENSE`, `CHANGELOG.md`, `.gitignore`, `examples/demo-project/`
- Merged `v1.0` into `main`, pushed, tagged `v1.0.0`, published the release
- Decisions: [[2026-12-19-shared-script-library]],
  [[2026-12-19-refuse-mismatched-markers]],
  [[2026-12-19-personal-rules-inside-block]],
  [[2026-12-19-uninstall-moves-skills-to-backup]]

## Modified / uncommitted files
None.

## Test/build status
`/bin/bash tests/run.sh`: 34 passed on macOS bash 3.2. CI passed on the
`v1.0.0` commit (ShellCheck, Ubuntu, macOS).

## Blockers and known issues
- No blockers.
- Codex ignores `disable-model-invocation`, so it may start `project-setup` or
  `maintenance` on its own.

## Next steps
1. Confirm with the user that the Codex fix below is what they want next.
2. Create `skills/project-setup/agents/openai.yaml` and
   `skills/maintenance/agents/openai.yaml`, each with
   `allow_implicit_invocation: false` under `policy:`. Format:
   https://developers.openai.com/codex/skills. `install_skills()` in
   `install.sh` copies whole folders, so it needs no change.
3. `tests/run.sh`: add a test that both files reach `~/.agents/skills/`.
4. Update `README.md` (the paragraph below "How to run one"), `CHANGELOG.md`
   under `[Unreleased]`, and remove the item from `docs/ideas.md`.
