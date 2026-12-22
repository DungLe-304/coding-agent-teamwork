---
name: maintenance
description: Periodic cleanup of a multi-agent project's memory - sync AGENTS.md with the codebase, roll up old devlogs, mark superseded decisions. Run every 1-2 weeks.
disable-model-invocation: true
---

# Maintenance pass

1. **AGENTS.md** — compare against the actual codebase (commands, directory
   map, stack). Fix anything outdated. Keep it under 150 lines.
   Compare its Session protocol with the one in `../project-setup/SKILL.md`
   (relative to this skill's folder) and propose the missing lines. Keep the
   project's own changes.
   Check that its "Recommended skills" still fit the project, and propose what to
   add or remove. Do not propose removing a skill only because this tool does not
   have it. If it has no such section, offer to add one. For both, follow the step
   "Choose recommended skills" in `../project-setup/SKILL.md`.
2. **Devlog roll-up** — summarize devlogs older than 2 weeks into
   `docs/devlog/summary.md` (key progress, decisions, lessons). Keep the
   original files.
3. **Decisions** — find decisions that later ones replaced; set
   `status: superseded` and link to the replacement.
4. **handoff.md** — check it still matches `git status` and is not stale
   (step 4 of the start-session skill).
5. **Personal notes** — `docs/personal-notes.md` should be in `.gitignore`. If
   `git ls-files docs/personal-notes.md` shows that it is tracked, offer to run
   `git rm --cached docs/personal-notes.md`, which keeps the file on disk. Tell
   the user that earlier commits still contain it.
6. Show the user a summary of proposed changes and wait for approval before
   saving.
