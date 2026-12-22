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
- Handoff file: if docs/handoffs/<branch>.md exists for the current branch, with
  each `/` in the branch name written as `-`, this is a parallel task. Use that file
  wherever this protocol says docs/handoff.md, write the devlog to
  docs/devlog/YYYY-MM-DD-<branch>.md, and stay within the handoff's Task section.
  Do not edit docs/handoff.md, CHANGELOG.md, or AGENTS.md: put what they need under
  "For the merge" in the task handoff.
- Session start: read docs/handoff.md and run `git status`. Check whether the
  handoff is stale: `status: in progress`, a different branch, or commits made
  after it (the start-session skill has the commands). Also check
  docs/.session/active for another agent working in this folder, and ask the user
  before editing anything if there is one. Then summarize the current state in
  3 bullets before working.
- Milestones: after each finished step, and before each commit, briefly update
  docs/handoff.md in place. Set `status: in progress`, refresh the other
  frontmatter fields, then Done this session, Modified / uncommitted files (as
  they will be after the commit), and Next steps. No devlog entry yet.
  Pushing, merging, tagging, and releasing are not milestones.
- Never write push, pull request, CI, tag, or release status into
  docs/handoff.md: git and GitHub already have it, and the start-session skill
  checks it. If a failure needs a fix, list the fix under Next steps, naming the
  failing test or file. If a next step depends on a push or release, add a check,
  such as "Release v1.2, unless `git tag` already lists it".
- During work: when a design choice is made, add a note to docs/decisions/
  using docs/decisions/_template.md.
- Session end (when the user says "wrap up"): overwrite docs/handoff.md
  with `status: wrapped up`, describing the repo as it will be after the
  suggested commit. Write docs/devlog/YYYY-MM-DD.md from the template
  (append a new section if the file exists), and suggest a git commit message.
  For a release, wrap up first and include these files in the release commit.
- Never put session state in AGENTS.md.
- Only one agent edits a checkout at a time. Agents working in parallel each have
  their own worktree and branch. Do not switch branches in a task worktree, and do
  not change another task's worktree unless the user asks.
- Do not edit docs/personal-notes.md.
