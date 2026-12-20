---
name: maintenance
description: Periodic cleanup of a multi-agent project's memory - sync AGENTS.md with the codebase, roll up old devlogs, mark superseded decisions. Run every 1-2 weeks.
disable-model-invocation: true
---

# Maintenance pass

1. **AGENTS.md** — compare against the actual codebase (commands, directory
   map, stack). Fix anything outdated. Keep it under 150 lines.
2. **Devlog roll-up** — summarize devlogs older than 2 weeks into
   `docs/devlog/summary.md` (key progress, decisions, lessons). Keep the
   original files.
3. **Decisions** — find decisions that later ones replaced; set
   `status: superseded` and link to the replacement.
4. **handoff.md** — check it still matches `git status`.
5. Show the user a summary of proposed changes and wait for approval before
   saving.
