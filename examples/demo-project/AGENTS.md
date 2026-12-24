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

## Session protocol
- Helper agents: you are a helper if your task text says so, or if another agent, not
  the user, started you for one task (a subagent, or one tool called from another, such
  as Codex called from Claude Code).
  A session that the user opened is never a helper, even if another agent wrote the
  prompt. A helper skips the rest of this protocol, except the limits on worktrees and
  personal notes. It ignores docs/.session/active, does only its task, and does not
  edit docs/handoff.md, docs/handoffs/, docs/devlog/, or docs/decisions/. It does not
  commit, push, or switch branches unless its task says so. It ends with a report:
  files changed, tests run, what it saw work, design choices, and what is unfinished.
- Using helpers: the main agent owns the handoff, devlog, and decision notes. Start the
  task text with "You are a helper agent. Do only this task. Skip the session-start
  steps, do not edit the handoff, devlog, or decision notes, do not commit, and report
  what you changed." While a helper may edit this checkout, nobody else edits it, the
  main agent included. Helpers that only read can run at the same time. Helpers that
  edit at the same time each need their own worktree. Check a helper's changes with
  `git diff` before relying on them, then record them in the handoff as your own.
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
  they will be after the commit), Test/build status, and Next steps. No devlog
  entry yet.
  Pushing, merging, tagging, and releasing are not milestones.
- Verify, if this file has a Verify section: before you call a change in behavior done,
  see it work, as that section says. Never use production or real user data for that.
  In the handoff, under Test/build status, "Verified" is only for what you ran and saw
  work yourself, after its last change, with what you saw. A test or a helper's report
  is not enough. List every other changed behavior under "Not verified", with the
  reason, and keep earlier entries there until someone has verified them. This never
  blocks a handoff.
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
