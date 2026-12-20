---
date: 2026-12-19
status: accepted
---

# The English-only rule is a personal rule

## Context
`global-rules.md` required English for code, commits, and `docs/`. It applies to
every project of everyone who installs this setup, including projects that use
another language.

## Options considered
- Keep it and let users override it in `personal-rules.md`. The default would
  still be wrong for many projects.
- Remove it without a replacement. An agent that chats in one language might then
  start writing commits in that language in a project that uses another.
- Move it to `personal-rules.example.md` and follow the project's language.

## Decision
Move it. The global rule is now to follow the language the project already uses.
`project-setup` records that language in `AGENTS.md`.

## Reasoning
The language of a project belongs to the project, not to the tool.

## Consequences
Users who relied on the old rule must add it to their `personal-rules.md`. The
changelog says so.

Related: [[2026-12-19-personal-rules-inside-block]]
