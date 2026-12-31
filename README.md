# coding-agent-teamwork

[![CI](https://github.com/DungLe-304/coding-agent-teamwork/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/DungLe-304/coding-agent-teamwork/actions/workflows/ci.yml)
[![Latest release](https://img.shields.io/github/v/release/DungLe-304/coding-agent-teamwork)](https://github.com/DungLe-304/coding-agent-teamwork/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

**Start a task in Claude Code, continue it in Codex, finish it in Antigravity, without
explaining it again.**

You are halfway through a task in Claude Code when you hit your usage limit. You open the same
repo in Codex, and it knows nothing about the goal, what just changed, or the approach you rejected
an hour ago.

You cannot count on the chat coming with you, but every tool can read your repository. So this setup
keeps the context there, in Markdown files committed with your code. You say "wrap up" in one tool and
"start session" in the next.

Let Claude Code, OpenAI Codex, and Google Antigravity work together on the same repository:

- **[Hand off](docs/guide.md#handing-off):** stop in one tool and continue in another. The next
  agent reads what was done, what was decided, and what comes next.
- **[Work in parallel](docs/guide.md#working-in-parallel):** split work into independent tasks, one
  agent on each, every task in its own git worktree and branch. Then merge them one at a time.
- **[Use helper agents](docs/guide.md#helper-agents):** when an agent gives a task to a subagent or to
  another tool, the main agent keeps the notes and the helper only reports back.
- **[Review each other's work](docs/guide.md#reviewing-each-others-work):** one agent reviews what
  another wrote, by the same short rules in every tool.
- **[Verified work](docs/guide.md#seeing-a-change-work):** the handoff says what an agent ran and saw
  work, and what nobody has checked yet.

You open each session yourself: this setup never launches an agent. It gives the three tools the same
shared rules and skills, as plain Markdown files, and two Bash scripts install and remove them. No
dependencies.

<img src="docs/assets/handoff-demo.gif" width="600" alt="Nine captioned screenshots: Codex starts from Claude Code's commit, implements the feature, and stops without wrapping up. Antigravity sees that, asks whether Codex is still working, re-runs the tests, wraps up, and commits.">

These are selected frames from a real feature of this repo. Claude Code
[wrote the failing tests](https://github.com/DungLe-304/coding-agent-teamwork/commit/72f1a34),
Codex implemented the feature, and Antigravity noticed that Codex had not wrapped up, re-ran the
tests, and [committed](https://github.com/DungLe-304/coding-agent-teamwork/commit/8ebe281).
[More about this handoff](docs/trials.md#a-real-handoff)

## Quick start

You need macOS or Linux, and at least one of the three tools, which you have run at least once.
For Windows, see [Other places to run it](#other-places-to-run-it).

**1. Install the rules and skills** for every tool found on your machine:

```bash
git clone https://github.com/DungLe-304/coding-agent-teamwork.git
cd coding-agent-teamwork
./install.sh --dry-run
./install.sh
```

The `--dry-run` line is optional and only shows what would change. After the install, start a new
session in each tool, so that it loads the rules and skills.

**2. Set up your project.** Open your repo and type `/project-setup` in Claude Code or
Antigravity, or `$project-setup` in Codex. The agent looks at the repo, asks about what it cannot
work out, and creates `AGENTS.md`, `CLAUDE.md`, and `docs/`.

**3. Work, then hand off.** Say "wrap up" before you stop. The agent writes the handoff and suggests a
commit, which it only makes if you ask. In the next tool, say "start session": the agent sums up where
things stand, proposes the next step, and waits for your go-ahead.

## How it works

The installer gives each tool the same rules and seven skills. The rules tell every agent to read the
project's handoff when it starts and to update it after each finished step. If you run out of usage in
the middle of a task, the last finished step should already be written down, and `start-session` looks in
git for work that the handoff missed.

A handoff is short and exact, so that a different agent can continue from it. This is part of the
[one in the demo project](examples/demo-project/docs/handoff.md):

```markdown
## Test/build status
- Tests: `python3 -m unittest`, 3 passed.
- Verified: `python3 report.py sample.csv` prints food 44.45, rent 650.00, and
  transport 2.75.
- Not verified: `--month` on the command line. Only `load_rows()` is tested.

## Next steps
1. `report.py`, `main()`: add a `--json` flag that prints the dict from
   `totals()` with `json.dumps`. `Decimal` is not JSON serializable, so print
   amounts as strings to keep them exact.
```

The image shows all five ways of working together:

<img src="docs/assets/overview.svg" width="800" alt="How agents work together on one repository. Hand off: Claude Code, Codex, and Antigravity take turns; one says 'wrap up', the next says 'start session', and the context is in AGENTS.md, docs/handoff.md, docs/devlog/, and docs/decisions/. Work in parallel: split-work gives each task its own worktree and branch, and merge-work merges them one at a time. Helper agents: the main agent gives a helper one task, gets a report, and keeps the notes. Review: one agent reports findings on a change that another wrote, by the same rules in AGENTS.md, and edits nothing. Verified work: the handoff lists what an agent ran and saw work, and what is not verified, which start-session proposes to check.">

The tools in the image are examples: any of the three can take any part, and two of them, or even one,
are enough. The review rules and the checks behind "Verified work" are optional: `project-setup`
proposes them, and adds them only if you agree.

## Skills and when to use them

| Skill | When to use it | What it does |
|---|---|---|
| `project-setup` | Once per project | Creates the files listed below, and recommends some of your installed skills that fit the project. It never installs one |
| `start-session` | You start, or continue in another tool | Reads the handoff and checks that it is up to date. Reports push, pull request, and CI status, open review comments, parallel tasks, and what is not verified. Warns if another agent may be working in the folder, then proposes the next step |
| `wrap-up` | You stop, or switch tools | Checks that recent changes work, rewrites the handoff, updates the daily log, and suggests a commit |
| `log-decision` | You made an important choice | Records the decision, the reasons, and the options you rejected |
| `split-work` | You want 2 or 3 tasks done at the same time | Gives each task its own folder (a git worktree), branch, and handoff. You open an agent in each |
| `merge-work` | Those tasks are wrapped up | Merges them one at a time, runs the tests, checks the merged result, and offers to clean up |
| `maintenance` | Every week or two, or after an update of this setup | Proposes fixes for old notes and outdated rules, and keeps the checks, the review rules, and the recommended skills up to date |

**How to run one:** type `/wrap-up` in Claude Code and Antigravity, or `$wrap-up` in Codex. For three of
them you can also just say "start session", "wrap up", or "log this decision".

Claude Code and Codex run the other four only when you call them by name. Antigravity has no such setting,
so it may start them on its own. `project-setup` and `maintenance` ask before they overwrite anything, and
`split-work` and `merge-work` before they create, merge, or remove anything.

**A review needs no skill.** Open another tool and say "review the changes on this branch". It reports what
it finds, and the review rules tell it to edit nothing.

## What it adds to your repo

| File | What it holds |
|---|---|
| `AGENTS.md` | The project rules that every agent follows |
| `CLAUDE.md` | Makes Claude Code read `AGENTS.md` |
| `docs/project-brief.md` | The goals and the scope |
| `docs/handoff.md` | The current state, what was checked, and the next steps |
| `docs/devlog/` | A daily log |
| `docs/decisions/` | Past decisions, with the options you rejected and why |

It also adds templates, a file for ideas, and `docs/personal-notes.md`, which is only for you and is not
committed. You can read everything yourself, and `docs/` opens as an [Obsidian](https://obsidian.md)
vault.

## Install options

| Command | What it does |
|---|---|
| `./install.sh codex` | Installs for one tool: `claude`, `codex`, or `antigravity` |
| `git pull && ./install.sh` | Updates to the newest version |
| `./uninstall.sh` | Removes our rules, skills, and hook. Your own, and the files in your projects, stay |

Both scripts accept a tool name and `--dry-run`. They change these places:

| Tool | Global rules | Skills |
|---|---|---|
| Claude Code | `~/.claude/CLAUDE.md` | `~/.claude/skills/` |
| OpenAI Codex | `~/.codex/AGENTS.md` | `~/.agents/skills/` |
| Google Antigravity | `~/.gemini/AGENTS.md` | `~/.gemini/config/skills/` |

`install.sh` also adds a hook that [reminds an agent to update the
handoff](docs/guide.md#a-reminder-before-an-agent-stops). Codex asks you to approve it with `/hooks`.
If your `hooks.json` has other hooks too, both scripts leave it as it is and name the entry to add or remove.

Your own rules and skills stay. Ours go between two marker lines in the rules file, and a copy of
every file that is changed or removed goes to `~/.multi-agent-setup-backups/`. (The markers and
that folder still have the project's old name.)

To add rules of your own to every tool, copy `personal-rules.example.md` to `personal-rules.md`,
edit it, and run `./install.sh` again. Git ignores that file, so an update never touches it.

### Other places to run it

- **[Windows](docs/guide.md#windows-experimental) (experimental):** install
  [Git for Windows](https://git-scm.com/download/win), clone the repo, and run `.\install.cmd` in
  PowerShell or CMD. In WSL, use `./install.sh` as on Linux.
- **[Claude Code in the cloud](docs/guide.md#claude-code-in-the-cloud):** cloud sessions do not see
  the rules and skills on your computer. A short setup script installs them there.

## Before you rely on it

- **Nothing enforces the rules.** Agents follow them because they are told to. Skim the handoff
  before you switch tools, and read a command that deletes something before you approve it.
- **A pull request can carry instructions for your agent.** Do not open an agent on a stranger's
  branch. [Security](docs/SECURITY.md) explains how to review one safely.
- **Everything in `docs/` is public if your repo is.** Only `docs/personal-notes.md` stays on your
  computer.
- **One agent at a time in a folder.** `start-session` warns you if another may still be working
  there. To work at the same time, give each agent its own folder with `split-work`.
- **It was tested on small projects,** mostly on a Mac and often in a single run.
  [Trials](docs/trials.md) says what worked, what did not, and what nobody has tried.

The [guide](docs/guide.md) has the details, [more questions](docs/guide.md#more-questions), and all
[limitations](docs/guide.md#limitations).

## Questions

**Do I need all three tools?** No. It also helps with two, or with one tool across several sessions.

**Will it overwrite my own `CLAUDE.md` or `AGENTS.md`?** No. The installer changes only the part between
its markers, and `project-setup` asks before it touches a file that exists.

**Do I need Obsidian?** No. The notes are ordinary Markdown.

**Something does not work, or you have an idea?**
[Open an issue](https://github.com/DungLe-304/coding-agent-teamwork/issues). For a security problem,
follow [these steps](docs/SECURITY.md#reporting-a-problem) instead.

## Is this the right tool?

Use this if you switch between these three agents on the same repo. For a knowledge base that covers
your whole life or job, look at
[obsidian-second-brain](https://github.com/eugeniughelbur/obsidian-second-brain). To keep one set of
rules in sync across 30 or so agents, look at [Ruler](https://github.com/intellectronica/ruler).
Here is a [comparison](docs/guide.md#compared-with-similar-projects).

## Development

```bash
tests/run.sh
shellcheck -x install.sh uninstall.sh lib/common.sh tests/run.sh skills/start-session/remind-handoff.sh
```

The tests use temporary home folders, never your real one. This project uses its own setup: see
[AGENTS.md](AGENTS.md) for the rules and [docs/decisions](docs/decisions/) for the reasons behind the
design.

## License

[MIT](LICENSE)
