# expense-report

## Overview
A command-line tool that prints total expenses per category from a CSV file.
Goals and scope: `docs/project-brief.md`.

## Tech stack & commands
- Python 3.9+, standard library only
- Run: `python3 report.py sample.csv [--month YYYY-MM]`
- Test: `python3 -m unittest`

## Verify
How to see a change work, beyond the tests. Never use production or real user data.
- Report: `python3 report.py sample.csv` prints one line per category, sorted by name, with
  two decimals. Rent is 650.00.
- Month filter: the same command with `--month 2026-11` prints only food, 12.40.
- Needs the user: none

## Directory map
- `report.py` — the program
- `test_report.py` — tests
- `sample.csv` — example input
- `docs/` — handoff, devlog, decisions (Obsidian vault)

## Conventions & hard constraints
- No third-party packages.
- Amounts are `Decimal`, never `float`.

## Code Review Rules
- Reviewing: report what the change breaks or makes worse, such as wrong results, lost data,
  security problems, or a broken rule of this file. Give the file and line, and how it goes
  wrong. Leave out style. "No findings" is a good answer. Edit nothing unless the user asks.
- Answering a review: check each finding against the code first, whoever wrote it. Fix what
  holds, and say which findings you reject and why. Put what stays open under Next steps in
  the handoff.
- Always check, in this project: does an amount pass through `float` anywhere, and is a row
  dropped or counted twice without a message?

## Session protocol
- Helper agents: you are a helper if your task text says so, or if another agent, not
  the user, started you for one task. A session that the user opened is never a helper,
  even if another agent wrote the prompt. A helper does only its task and skips the rest
  of this protocol, except the limits on worktrees and personal notes. It ignores
  docs/.session/active, and does not edit docs/handoff.md, docs/handoffs/, docs/devlog/,
  or docs/decisions/. It does not commit, push, or switch branches unless its task says
  so. It ends with a report: files changed, tests run, what it saw work, design choices,
  and what is unfinished.
- Using helpers: you own the handoff, devlog, and decision notes. Start the task text
  with "You are a helper agent. Do only this task. Skip the session-start steps, do not
  edit the handoff, devlog, or decision notes, do not commit, and report what you
  changed." While a helper may edit this checkout, nobody else edits it, you included.
  Check a helper's changes with `git diff` before relying on them, then record them in
  the handoff as your own.
- Handoff file: docs/handoff.md. But if docs/handoffs/<branch>.md exists for the current
  branch, with each `/` in the branch name written as `-`, this is a parallel task: use
  that file instead, stay within its Task section, and write the devlog to
  docs/devlog/YYYY-MM-DD-<branch>.md. Do not edit docs/handoff.md, CHANGELOG.md, or
  AGENTS.md: put what they need under "For the merge" in the task handoff.
- Session start: read the handoff and run `git status`. Check whether the handoff is
  stale: `status: in progress`, a different branch, or commits made after it (the
  start-session skill has the commands). If docs/.session/active names another agent
  working in this folder, ask the user before editing anything. Then summarize the
  current state in 3 bullets before working.
- Milestones: after each finished step, and before each commit, briefly update the
  handoff in place: `status: in progress`, the other frontmatter fields, Done this
  session, Modified / uncommitted files (as they will be after the commit), Test/build
  status, and Next steps. No devlog entry yet. Pushing, merging, tagging, and releasing
  are not milestones.
- Verify, if this file has a Verify section: before you call a change in behavior done,
  see it work, as that section says. Never use production or real user data for that.
  In the handoff, "Verified" is only for what you ran and saw work yourself, after its
  last change, with what you saw. A test or a helper's report is not enough. List every
  other changed behavior under "Not verified", with the reason, and keep earlier entries
  there until someone has verified them. This never blocks a handoff.
- Never write push, pull request, CI, tag, or release status into the handoff: git and
  GitHub already have it. If a failure needs a fix, list the fix under Next steps,
  naming the failing test or file. If a next step depends on a push or release, add a
  check, such as "Release v1.2, unless `git tag` already lists it".
- Design choices: add a note to docs/decisions/ from docs/decisions/_template.md.
- Session end (when the user says "wrap up"): overwrite the handoff with
  `status: wrapped up`, describing the repo as it will be after the suggested commit.
  Write docs/devlog/YYYY-MM-DD.md from the template (append a new section if the file
  exists), and suggest a git commit message. If the session before yours was not wrapped
  up, say in the devlog what it did, and name its agent. For a release, wrap up first and
  include these files in the release commit.
- Never put session state in AGENTS.md. Do not edit docs/personal-notes.md.
- Only one agent edits a checkout at a time. Agents or helpers that edit in parallel each
  have their own worktree and branch. Do not switch branches in a task worktree, and do
  not change another task's worktree unless the user asks.
