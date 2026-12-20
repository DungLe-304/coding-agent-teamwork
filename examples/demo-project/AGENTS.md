# expense-report

## Overview
A command-line tool that prints total expenses per category from a CSV file.
Goals and scope: `docs/project-brief.md`.

## Tech stack & commands
- Python 3.9+, standard library only
- Run: `python3 report.py sample.csv [--month YYYY-MM]`
- Test: `python3 -m unittest`

## Directory map
- `report.py` — the program
- `test_report.py` — tests
- `sample.csv` — example input
- `docs/` — handoff, devlog, decisions (Obsidian vault)

## Conventions & hard constraints
- No third-party packages.
- Amounts are `Decimal`, never `float`.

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
