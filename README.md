# multi-agent-setup

[![CI](https://github.com/DungLe-304/multi-agent-setup/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/DungLe-304/multi-agent-setup/actions/workflows/ci.yml)
[![Latest release](https://img.shields.io/github/v/release/DungLe-304/multi-agent-setup)](https://github.com/DungLe-304/multi-agent-setup/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

Let Claude Code, OpenAI Codex, and Google Antigravity continue each other's
work on the same repository.

Plain Markdown files, two Bash scripts, no dependencies.

<img src="docs/assets/handoff-demo.gif" width="600" alt="Nine captioned screenshots: Codex starts from Claude Code's commit, implements the feature, and stops without wrapping up. Antigravity sees that, asks whether Codex is still working, re-runs the tests, wraps up, and commits.">

What you see here, and what it does not prove: [A real handoff](#a-real-handoff).

## The problem

You are halfway through a task in Claude Code and hit your usage limit. You
open the same repo in Codex, and it knows nothing: not the goal, not what was
just changed, not the approach you rejected an hour ago. So you explain it all
again.

Chat history stays inside each tool. The repository is the one thing they all
share, so this setup keeps the context there:

- **`AGENTS.md`** holds the project rules, which rarely change.
- **`docs/`** holds the current state, a daily log, and past decisions. It is
  also an [Obsidian](https://obsidian.md) vault, so you can read and link the
  notes yourself.

Both are committed with the code. The agent updates a short handoff after each
finished step, so there is one even if you run out of usage mid-task. When you
stop on your own terms, you say "wrap up" and it writes a complete one. The next
agent, whichever tool it runs in, reads the handoff and continues.

## How it works

```mermaid
flowchart TB
    subgraph machine["Once per machine: install.sh"]
        S["global-rules.md<br/>+ personal-rules.md<br/>+ 5 skills"]
    end
    S --> C["Claude Code"]
    S --> X["OpenAI Codex"]
    S --> A["Google Antigravity"]
    subgraph repo["In each project, committed with the code"]
        R["AGENTS.md<br/>rules"]
        H["docs/handoff.md<br/>current state"]
        L["docs/devlog/<br/>daily log"]
        D["docs/decisions/<br/>what was decided and why"]
    end
    C <--> repo
    X <--> repo
    A <--> repo
```

[examples/demo-project](examples/demo-project/) shows what these files look like
after three sessions with three different agents. Its
[handoff](examples/demo-project/docs/handoff.md) is the best place to start.

## A real handoff

One feature of this repo was passed through all three agents:

1. **Claude Code** wrote failing tests and committed them with a handoff
   ([72f1a34](https://github.com/DungLe-304/multi-agent-setup/commit/72f1a34)).
2. **Codex** implemented the feature and updated the handoff. It finished its
   turn, but did not wrap up or commit.
3. **Antigravity** saw that the handoff was still `in progress`, asked whether
   Codex was still working, re-ran the tests, wrapped up, and committed
   ([8ebe281](https://github.com/DungLe-304/multi-agent-setup/commit/8ebe281)).

The GIF at the top shows selected frames, not the full sessions. Antigravity
calls the Codex session "interrupted", but Codex was not cut off mid-edit: its
code was complete and all tests passed.

A session that stops partway through a change was tested separately, once, on a small
Python repo. Claude Code had changed the test and one of two functions, so the program
crashed. The handoff still said `wrapped up`, because Claude Code had not updated it.
Antigravity found the unfinished change through git, asked before continuing, and
finished it without losing work. The stopping point was partly reconstructed: see the
[test log](docs/devlog/2026-12-22.md).

Chat sync between Claude and Codex was on, so Codex may have had access to synced
Claude chats as well as the repo. That makes its step weaker evidence for the
handoff files than Antigravity's.

## Quick start

You need macOS or Linux, and at least one of the three tools, run at least once.

**1. Install for every tool found on your machine**

```bash
git clone https://github.com/DungLe-304/multi-agent-setup.git
cd multi-agent-setup
./install.sh --dry-run
./install.sh
```

The `--dry-run` line is optional: it shows what would change, without changing
anything.

Then start a new session in each tool so it loads the changes.

**2. Set up a project.** Open your repo in Claude Code or Antigravity and type
`/project-setup`, or in Codex `$project-setup`. The agent looks at the repo,
asks about anything it cannot work out, and creates `AGENTS.md`, `CLAUDE.md`,
and `docs/`. It also proposes a few of your installed skills that fit the project,
and lists the ones you approve in `AGENTS.md`. It never installs any.

**3. Work, then hand off.** Say "wrap up" before you stop. In the next tool,
say "start session".

### Options

| Command | What it does |
|---|---|
| `./install.sh` | Install for every tool found. Run it again after `git pull` to update. |
| `./install.sh codex` | Only one tool: `claude`, `codex`, or `antigravity` |
| `./install.sh --dry-run` | Show what would change, without changing anything |
| `./uninstall.sh` | Remove the rules and the skills. Also takes a tool name and `--dry-run`. |

### Personal rules

For rules of your own in every tool, such as "commit messages are always in
English":

```bash
cp personal-rules.example.md personal-rules.md
```

Edit `personal-rules.md`, then install again:

```bash
./install.sh
```

`personal-rules.md` is gitignored, so `git pull` never touches it.

## Where files are installed

| Tool | Global rules | Skills |
|---|---|---|
| Claude Code | `~/.claude/CLAUDE.md` | `~/.claude/skills/` |
| OpenAI Codex | `~/.codex/AGENTS.md` | `~/.agents/skills/` |
| Google Antigravity | `~/.gemini/AGENTS.md` | `~/.gemini/config/skills/` |

The rules go between two marker lines,
`<!-- BEGIN multi-agent-setup -->` and `<!-- END multi-agent-setup -->`.
Everything outside them is yours and is kept. Before a file is changed or
removed, a copy goes to `~/.multi-agent-setup-backups/<date-time>/`.

## Skills

| Skill | What it does | When |
|---|---|---|
| `project-setup` | Creates `AGENTS.md`, `CLAUDE.md`, and `docs/`, and recommends installed skills | Once per project |
| `start-session` | Reads the handoff, checks whether it is stale, checks push, pull request, and CI status, proposes the next step | Start of a session |
| `wrap-up` | Rewrites the handoff, updates the daily log, suggests a commit | End of a session |
| `log-decision` | Records a decision with its alternatives and reasons | After an important choice |
| `maintenance` | Cleans up old notes and outdated rules, and keeps the recommended skills up to date | Every week or two |

How to run one:

| Tool | Type | Or say |
|---|---|---|
| Claude Code | `/wrap-up` | "wrap up" |
| OpenAI Codex | `$wrap-up`, or pick it from `/skills` | "wrap up" |
| Google Antigravity | `/wrap-up` | "wrap up" |

In Claude Code and Codex, `project-setup` and `maintenance` only run when you
call them by name. Antigravity has no such setting, so it may start them on its
own. Both ask before they overwrite anything.

## FAQ

**Will this overwrite my own CLAUDE.md or AGENTS.md?**
No. The installer only manages the part between its markers. If a marker is
missing, it leaves the file alone and tells you how to fix it.

**Do I need Obsidian?**
No. The notes are ordinary Markdown. Obsidian only adds clickable links between
notes and a graph view.

**Should I commit `docs/`?**
Yes, that is how the next agent, or you on another computer, gets the context.
In a public repo, remember that everyone can read it. Only
`docs/personal-notes.md` stays on your computer: `project-setup` adds it to
`.gitignore`. If you set up a project with v1.0, run the `maintenance` skill to
check that it is not committed.

**Can two agents work at the same time?**
Not in the same checkout. The handoff assumes one agent at a time.

**Why is there no GEMINI.md?**
Antigravity reads `AGENTS.md`. It would load a `GEMINI.md` as well, so you would
have two sets of rules to keep in sync.

**Codex ignores the rules. Why?**
If `~/.codex/AGENTS.override.md` exists, Codex reads it instead of
`~/.codex/AGENTS.md`.

**What if I run out of usage before I wrap up, or forget to?**
Agents are told to update the handoff after every finished step, so it should be
at most one step behind. It is marked `in progress` from the first update until you
wrap up. If the agent stops before that, `start-session` still finds uncommitted
changes through git. It also warns about later commits that the handoff does not cover.

**Do I need another handoff commit after a push or release?**
No. The handoff leaves out push, pull request, CI, tag, and release status, and
`start-session` looks it up. Pull request and CI status needs the
[GitHub CLI](https://cli.github.com/) (`gh`). Without it, `start-session` says so
and skips that part. For a release, wrap up first and put the handoff in the release
commit.

**How do I update a project I set up with an older version?**
Run `git pull` and `./install.sh` in this repo, then the `maintenance` skill in
your project. It proposes the new lines for the project's `AGENTS.md`, and offers
to add a list of recommended skills if there is none.

## Compared with similar projects

These solve related problems, and you may want one of them instead. Details are
from their READMEs in December 2026.

| | multi-agent-setup | [obsidian-second-brain](https://github.com/eugeniughelbur/obsidian-second-brain) | [Ruler](https://github.com/intellectronica/ruler) |
|---|---|---|---|
| Main purpose | Hand off work on one repo between agents | Long-term memory in a personal Obsidian vault | Keep one set of rules in sync across many agents |
| Where context lives | In the project repo, next to the code | In your vault; its Crew feature keeps a shared log in any folder | In `.ruler/`, copied to each agent's own files |
| Tracks progress and decisions | Yes | Yes, plus research, web and PDF import, and search | No, rules and configuration only |
| Supported agents | 3 | 8 | 30 or so |
| Background agents | None | Optional scheduled agents | None |
| Needs | Bash | Python for many features | Node.js |

- Choose **obsidian-second-brain** if you want a knowledge base that covers your
  whole life or job, not one repository.
- Choose **Ruler** if you use many different agents, or also need to share MCP
  server settings.

## Limitations

- **No Windows support yet.** WSL should behave like Linux, but it is untested.
- **Agents follow the rules because they are told to.** Nothing enforces them.
  Skim the handoff before you switch tools.
- **Only the default config folders are supported.** Custom locations set with
  variables such as `CODEX_HOME` are ignored.
- **Antigravity also reads `~/.agents/skills/`**, the folder used for Codex. If
  you uninstall only `antigravity`, it can still see the skills installed for
  Codex.
- **Skill recommendations come from one tool.** The agent only sees the skills of
  the tool it runs in. In Claude Code and Codex, it also cannot see skills that
  only run when you call them by name.
- **Skills are matched by name.** If you already have a skill called, for
  example, `maintenance`, the installer replaces it and puts yours in the backup
  folder.

## Development

```bash
tests/run.sh
shellcheck -x install.sh uninstall.sh lib/common.sh tests/run.sh
```

The tests use temporary home folders, never your real one.

The project uses its own setup: see [AGENTS.md](AGENTS.md) for the rules and
[docs/decisions](docs/decisions/) for the reasons behind the design.

## License

[MIT](LICENSE)
