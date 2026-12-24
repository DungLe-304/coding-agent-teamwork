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
   commands, how to see a change work, deadlines), ask me in one short list
   before writing files.
4. If AGENTS.md, CLAUDE.md, or docs/ already exist, show me what is there and
   ask whether to merge or skip. Never overwrite silently.

## Step 2 — Choose recommended skills
1. Compare the project's stack and goals with the skills in your own list of
   installed skills, including plugin skills. If you cannot see such a list, ask
   me to paste the names from this tool's skill menu.
2. Read a candidate's SKILL.md if its description is missing or shortened. Do not
   guess from the name.
3. Propose about 3 to 8 skills, each with one line on when to use it in this
   project. Propose fewer if fewer fit. Leave out project-setup, start-session,
   wrap-up, log-decision, maintenance, split-work, and merge-work: they belong to
   this setup.
4. You may also name missing skills worth adding, in chat only. Never install
   anything.
5. Show me the proposal and wait for my approval. Only the skills I approve go
   into AGENTS.md, in this section, before the Session protocol. Write names
   without a plugin prefix (`skill`, not `plugin:skill`). Keep the prefix if two
   installed skills share the name:

```markdown
## Recommended skills
Names usually have no plugin prefix; your tool may show one. If a skill is missing,
tell the user once, then work without it. Never install it.
- `skill-name`: when to use it in this project
```

If nothing fits or I decline, say so and leave the section out.

## Step 3 — Create AGENTS.md (repo root)
Single source of truth for rules. Under 150 lines. Static content only.
Sections:
- **Overview** — 3–5 lines, link to `docs/project-brief.md`
- **Tech stack & commands** — install, build, run, test
- **Verify** — how to see a change work, as described below the Session protocol
- **Directory map**
- **Conventions & hard constraints** — include the language for code, commits,
  and docs/: the one the repo already uses. Ask me if it is new or mixed.
- **Recommended skills** — only what I approved in step 2
- **Session protocol** (copy exactly, adapt paths if needed):

```markdown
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
```

### The Verify section
Tests can pass while the program does not work. This section tells every agent how to see
a change work the way a user would, and what to expect:

```markdown
## Verify
How to see a change work, beyond the tests. Never use production or real user data.
- What it shows: `command` or steps, and what you should see
- Needs the user: what an agent cannot or must not check alone, or "none"
```

1. Find out how the project is run or used: a command, a page to open, a request to send,
   a file to look at. Choose the few checks that cover the main parts.
2. Try each check once if it is safe, and write down what you really saw. Never write a
   check that you only assume works. If you do not know one, ask me.
3. Leave out anything that touches production, real user data, or money, or that sends
   something to other people. Put it under "Needs the user".
4. Show me the section and wait for my approval. If I decline, leave it out.
5. Keep it under about 10 lines. If it needs more, put the steps in `docs/verify.md` and
   leave a link here.

## Step 4 — Create CLAUDE.md (repo root)
```markdown
@AGENTS.md

## Claude-specific notes
- (none yet)
```

## Step 5 — Update .gitignore
Do this before creating docs/, so that private notes are never committed.
Append (create the file if missing):
```
docs/.obsidian/workspace*.json
docs/personal-notes.md
```
If `git ls-files docs/personal-notes.md` shows that the file is already tracked,
tell me: ignoring it is not enough then.

## Step 6 — Create docs/ as an Obsidian vault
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
- `docs/SECURITY.md` — only if the project needs one, for example because it is public, or
  handles secrets or other people's data. Propose it in chat first: what to protect, whom to
  trust, what is out of scope, and how to report a problem. Never create an empty one.
- `docs/personal-notes.md` — for the user only, not committed; header line says
  agents may read but never edit

Do NOT create GEMINI.md.

## Step 7 — Report
Do not commit; suggest a commit message instead.
List every file created, show AGENTS.md in full, and remind the user to open
`docs/` as an Obsidian vault.
