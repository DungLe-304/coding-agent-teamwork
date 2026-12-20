---
name: project-setup
description: Set up a repository for multi-agent collaboration (Claude Code, Codex, Antigravity) with AGENTS.md, CLAUDE.md, and a docs/ Obsidian vault for handoff, devlog, and decisions. Run once at the start of a project.
disable-model-invocation: true
---

# Project setup for multi-agent collaboration

Goal: any agent (Claude Code, OpenAI Codex, Google Antigravity) can open this
repo, understand the project, and continue where the last agent stopped.

## Step 1 — Gather facts (do not invent)
1. Inspect the repo: directory tree, config/manifest files, README, recent
   `git log --oneline -20`.
2. Use any project overview I gave in this conversation.
3. If anything essential is still unknown (goals, stack, build/run/test
   commands, deadlines), ask me in one short list before writing files.
4. If AGENTS.md, CLAUDE.md, or docs/ already exist, show me what is there and
   ask whether to merge or skip. Never overwrite silently.

## Step 2 — Create AGENTS.md (repo root)
Single source of truth for rules. Under 150 lines. Static content only.
Sections:
- **Overview** — 3–5 lines, link to `docs/project-brief.md`
- **Tech stack & commands** — install, build, run, test
- **Directory map**
- **Conventions & hard constraints** — include the language for code, commits,
  and docs/: the one the repo already uses. Ask me if it is new or mixed.
- **Session protocol** (copy exactly, adapt paths if needed):

```markdown
## Session protocol
- Session start: read docs/handoff.md and run `git status`. Check whether the
  handoff is stale: `status: in progress`, a different branch, or commits made
  after it (the start-session skill has the commands). Then summarize the
  current state in 3 bullets before working.
- Milestones: after each finished step, and before each commit, briefly update
  docs/handoff.md in place. Set `status: in progress`, refresh the other
  frontmatter fields, then Done this session, Modified / uncommitted files (as
  they will be after the commit), and Next steps. No devlog entry yet.
- During work: when a design choice is made, add a note to docs/decisions/
  using docs/decisions/_template.md.
- Session end (when the user says "wrap up"): overwrite docs/handoff.md
  with `status: wrapped up`, describing the repo as it will be after the
  suggested commit. Write docs/devlog/YYYY-MM-DD.md from the template
  (append a new section if the file exists), and suggest a git commit message.
- Never put session state in AGENTS.md.
- Only one agent edits the repo at a time.
- Do not edit docs/personal-notes.md.
```

## Step 3 — Create CLAUDE.md (repo root)
```markdown
@AGENTS.md

## Claude-specific notes
- (none yet)
```

## Step 4 — Update .gitignore
Do this before creating docs/, so that private notes are never committed.
Append (create the file if missing):
```
docs/.obsidian/workspace*.json
docs/personal-notes.md
```
If `git ls-files docs/personal-notes.md` shows that the file is already tracked,
tell me: ignoring it is not enough then.

## Step 5 — Create docs/ as an Obsidian vault
Use Obsidian-flavored Markdown: YAML frontmatter, `[[wikilinks]]` between
related notes, `#tags` sparingly.

- `docs/project-brief.md` — goals, scope, non-goals, deadlines, success criteria
- `docs/_handoff-template.md` — exact copy of `templates/handoff.md` from this
  skill's folder
- `docs/handoff.md` — filled in from that template, keeping every section
- `docs/devlog/_template.md` — frontmatter `date`, `agent`; sections: Summary,
  Changes, Problems & fixes, Decisions (wikilinks), Open questions
- `docs/decisions/_template.md` — frontmatter `date`, `status`
  (proposed | accepted | superseded); sections: Context, Options considered,
  Decision, Reasoning, Consequences
- `docs/ideas.md` — loose backlog
- `docs/personal-notes.md` — for the user only, not committed; header line says
  agents may read but never edit

Do NOT create GEMINI.md.

## Step 6 — Report
Do not commit; suggest a commit message instead.
List every file created, show AGENTS.md in full, and remind the user to open
`docs/` as an Obsidian vault.
