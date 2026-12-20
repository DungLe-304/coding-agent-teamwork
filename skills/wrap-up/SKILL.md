---
name: wrap-up
description: End a work session or hand off to another AI agent - update docs/handoff.md and today's devlog, then suggest a commit. Use when the user says "wrap up", "hand off", "switching to Codex/Antigravity", or is about to run out of usage.
---

# Wrap up / handoff

Stop all new feature work. Then:

1. Run `git status` and `git diff --stat`. Run the test/build command from
   AGENTS.md if it is quick; record the result.
2. **Overwrite** `docs/handoff.md`:
   - frontmatter: `updated: <YYYY-MM-DD HH:MM>`, `last_agent: <your agent name: Claude Code | Codex | Antigravity>`
   - Current objective
   - Done this session (with exact file paths)
   - Modified / uncommitted files
   - Test/build status
   - Blockers and known issues
   - Next steps — numbered, each naming exact files/functions, specific
     enough that a different agent can continue with zero guesswork
3. Write `docs/devlog/<YYYY-MM-DD>.md` from `docs/devlog/_template.md`.
   If the file already exists, append a new section with the time and agent.
   Link any decisions with `[[wikilinks]]`.
4. If a design decision was made this session and not yet logged, create it in
   `docs/decisions/` from the template.
5. Do not touch AGENTS.md, CLAUDE.md, or docs/personal-notes.md.
6. Suggest a git commit message (e.g. `wip: <summary> (handoff)`). Do not commit
   unless the user asks.
7. Confirm in 2–3 lines what was saved.
