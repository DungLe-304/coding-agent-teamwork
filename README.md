# coding-agent-teamwork

[![CI](https://github.com/DungLe-304/coding-agent-teamwork/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/DungLe-304/coding-agent-teamwork/actions/workflows/ci.yml)
[![Latest release](https://img.shields.io/github/v/release/DungLe-304/coding-agent-teamwork)](https://github.com/DungLe-304/coding-agent-teamwork/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

Let Claude Code, OpenAI Codex, and Google Antigravity work together on the same
repository:

- **[Hand off](#a-real-handoff):** stop in one tool and continue in another. The next
  agent reads what was done, what was decided, and what comes next.
- **[Work in parallel](#working-in-parallel):** split work into independent tasks, one
  agent on each, every task in its own git worktree and branch. Then merge them one at a
  time.
- **[Use helper agents](#helper-agents):** when an agent gives a task to a subagent or to
  another tool, the main agent keeps the notes and the helper only reports back.
- **[Review each other's work](#reviewing-each-others-work):** one agent reviews what another
  wrote, by the same short rules in every tool.
- **[Verified work](#seeing-a-change-work):** the handoff says what an agent ran and saw
  work, and what nobody has checked yet.

You open each session yourself: this setup never launches an agent. It gives the three tools
the same shared rules and skills, as plain Markdown files, and two Bash scripts install and
remove them. No dependencies.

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

<img src="docs/assets/overview.svg" width="800" alt="How agents work together on one repository. Hand off: Claude Code, Codex, and Antigravity take turns; one says 'wrap up', the next says 'start session', and the context is in AGENTS.md, docs/handoff.md, docs/devlog/, and docs/decisions/. Work in parallel: split-work gives each task its own worktree and branch, and merge-work merges them one at a time. Helper agents: the main agent gives a helper one task, gets a report, and keeps the notes. Review: one agent reports findings on a change that another wrote, by the same rules in AGENTS.md, and edits nothing. Verified work: the handoff lists what an agent ran and saw work, and what is not verified, which start-session proposes to check.">

The order and the tools are examples: any of the three can take any part. The review
rules and the Verify section are optional. `install.sh` runs once per machine and gives each
tool the same rules and skills.

[examples/demo-project](examples/demo-project/) shows what these files look like
after three sessions with three different agents. Its
[handoff](examples/demo-project/docs/handoff.md) is the best place to start.

## A real handoff

One feature of this repo was passed through all three agents:

1. **Claude Code** wrote failing tests and committed them with a handoff
   ([72f1a34](https://github.com/DungLe-304/coding-agent-teamwork/commit/72f1a34)).
2. **Codex** implemented the feature and updated the handoff. It finished its
   turn, but did not wrap up or commit.
3. **Antigravity** saw that the handoff was still `in progress`, asked whether
   Codex was still working, re-ran the tests, wrapped up, and committed
   ([8ebe281](https://github.com/DungLe-304/coding-agent-teamwork/commit/8ebe281)).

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

You need macOS or Linux, and at least one of the three tools, run at least once. On Windows,
see [Windows](#windows-experimental).

**1. Install for every tool found on your machine**

```bash
git clone https://github.com/DungLe-304/coding-agent-teamwork.git
cd coding-agent-teamwork
./install.sh --dry-run
./install.sh
```

The `--dry-run` line is optional: it shows what would change, without changing
anything.

Then start a new session in each tool so it loads the changes.

**2. Set up a project.** Open your repo in Claude Code or Antigravity and type
`/project-setup`, or in Codex `$project-setup`. The agent looks at the repo,
asks about anything it cannot work out, and creates `AGENTS.md`, `CLAUDE.md`,
and `docs/`. It also proposes how agents can [see a change work](#seeing-a-change-work),
and a few of your installed skills that fit the project. It lists what you approve in
`AGENTS.md`. It never installs a skill.

**3. Work, then hand off.** Say "wrap up" before you stop. In the next tool,
say "start session".

### Options

| Command | What it does |
|---|---|
| `./install.sh` | Install for every tool found. Run it again after `git pull` to update. |
| `./install.sh codex` | Only one tool: `claude`, `codex`, or `antigravity` |
| `./install.sh --dry-run` | Show what would change, without changing anything |
| `./uninstall.sh` | Remove our rules and skills, and keep your own. Also takes a tool name and `--dry-run`. |

### Windows (experimental)

Install [Git for Windows](https://git-scm.com/download/win), which includes Git Bash. Then
in PowerShell or CMD:

```powershell
git clone https://github.com/DungLe-304/coding-agent-teamwork.git
cd coding-agent-teamwork
.\install.cmd --dry-run
.\install.cmd
```

`install.cmd` and `uninstall.cmd` find Git Bash and run the same scripts, with the same
options. The files go to the same places, with your user folder (`%USERPROFILE%`) as `~`.

The skills contain Bash commands, but Codex and Antigravity run commands in PowerShell on
Windows. So the global rules tell the agent to run those commands in Git Bash. Read each
command before you approve it, above all in `merge-work`, which removes branches and folders.

**What was tried:** the test suite passes on Windows, and there was one trial with the Codex
and Antigravity apps, on a small repo on Windows 10. Codex set up the project, split the work,
and merged it. Antigravity took over from Codex, and each of them did one task. The cleanup
removed the merged task and kept the one with a later commit. Antigravity ran the commands of
`start-session` in Git Bash, and Codex the cleanup of `merge-work`. For `split-work`, Codex
used PowerShell and first needed permission to write to git's own files. `uninstall.cmd`
removed everything again. **Not tried:** Claude Code on Windows, pull requests, and squash
merges there.

WSL also works: clone the repo and run `./install.sh` inside it, as on Linux. An install in
WSL and one in Windows do not see each other.

### Claude Code in the cloud

Cloud sessions, including the threads of a Claude Code project, do not read the rules and
skills in `~/.claude/` on your computer. To install them there, add this
[setup script](https://code.claude.com/docs/en/cloud-environments#setup-scripts) to your
cloud environment:

```bash
#!/bin/bash
mkdir -p ~/.claude
git clone --depth 1 https://github.com/DungLe-304/coding-agent-teamwork.git ~/coding-agent-teamwork &&
  ~/coding-agent-teamwork/install.sh claude || true
```

Then start a new session. It should offer `/start-session` and `/wrap-up`. If it does not,
the clone may have been refused: add this repository to the session and try again.

- The script gets the newest version each time the environment is rebuilt. To stay on one
  version, add `--branch` and a release tag to `git clone`.
- `personal-rules.md` is not included, because it is only on your computer.
- Commit and push the handoff before you leave a cloud session. Work that is not pushed is
  lost with the machine, and the next tool cannot see it.
- A new cloud session starts on the default branch. If the handoff is on another branch, name
  that branch when you start: "check out `<branch>`, then start session".
- Use `split-work` and `merge-work` on your computer. A cloud session has its own clone, so
  it does not see the worktrees of the other tasks.

**What was tried:** the script in one cloud environment, with this repo, and then one full
handoff between two threads of a Claude Code project. The first ran `start-session`, made a
small change, ran `wrap-up`, and pushed its branch. The second was told only the name of the
branch. It ran `start-session`, and named the change, what was not verified, and the right next
step. In another trial, Codex on a Mac took over a branch from a cloud session, ran the check
that the handoff asked for, and handed it back. **Not tried:** the other skills in a cloud
session, a handoff from there to Antigravity, and a repo other than this one.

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
Everything outside them is yours and is kept. So are your own skills, even one that has the
name of ours. Before a file is changed or removed, a copy goes to
`~/.multi-agent-setup-backups/<date-time>/`.

The markers and the backup folder keep the project's old name, `multi-agent-setup`, so
that existing installs can still be updated and removed.

## Skills

| Skill | What it does | When |
|---|---|---|
| `project-setup` | Creates `AGENTS.md`, `CLAUDE.md`, and `docs/`, and recommends installed skills | Once per project |
| `start-session` | Reads the handoff, checks whether it is stale, checks push, pull request, and CI status, lists unresolved review comments, names what is not verified yet, lists parallel tasks, warns if another agent may be working in the folder, proposes the next step | Start of a session |
| `wrap-up` | Checks that recent changes work, rewrites the handoff, updates the daily log, suggests a commit | End of a session |
| `log-decision` | Records a decision with its alternatives and reasons | After an important choice |
| `split-work` | Splits work into 2 or 3 independent tasks, each with its own worktree, branch, and handoff | To work in parallel |
| `merge-work` | Merges finished tasks one at a time, with tests, checks the merged result, and cleans up their worktrees | When the tasks are wrapped up |
| `maintenance` | Cleans up old notes and outdated rules, and keeps the Verify section, the review rules, and the recommended skills up to date | Every week or two |

How to run one:

| Tool | Type | Or say |
|---|---|---|
| Claude Code | `/wrap-up` | "wrap up" |
| OpenAI Codex | `$wrap-up`, or pick it from `/skills` | "wrap up" |
| Google Antigravity | `/wrap-up` | "wrap up" |

In Claude Code and Codex, `project-setup`, `split-work`, `merge-work`, and
`maintenance` only run when you call them by name. Antigravity has no such setting,
so it may start them on its own. `project-setup` and `maintenance` ask before they
overwrite anything, and `split-work` and `merge-work` before they create, merge, or
remove anything.

## Seeing a change work

Tests can pass while the program does not work. So `AGENTS.md` can have a short Verify
section, which tells every agent how to see a change work the way a user would. This is the
one in the [demo project](examples/demo-project/AGENTS.md):

```markdown
## Verify
How to see a change work, beyond the tests. Never use production or real user data.
- Report: `python3 report.py sample.csv` prints one line per category, sorted by name, with
  two decimals. Rent is 650.00.
- Month filter: the same command with `--month 2026-11` prints only food, 12.40.
- Needs the user: none
```

The handoff then says what was seen, and what was not:

```markdown
## Test/build status
- Tests: `python3 -m unittest`, 3 passed.
- Verified: `python3 report.py sample.csv` prints food 44.45, rent 650.00, and
  transport 2.75.
- Not verified: `--month` on the command line. Only `load_rows()` is tested.
```

- **"Verified" means that the agent ran it and saw it work** after the last change. A test
  or a helper's report is not enough.
- **"Not verified" stays in the handoff** until someone has checked it. `start-session` names
  it and proposes to check it first.
- **It never blocks you.** You can always wrap up, and a project without a Verify section
  works as before.
- `project-setup` proposes the section for a new project, and `maintenance` for one that you
  already have. Neither adds it without your approval.

**What was tried:** all of it once, on a Mac, on three small copies of the demo project.

- **A handoff through all three tools,** with a bug that the tests did not catch: `--month` did
  nothing. Claude Code named it as not verified, was told to leave it, and kept it on the list.
  Codex checked it first, and fixed the bug. The bug was easy to find, because Claude Code had
  already seen the cause in the code and wrote it in the handoff.
- **`project-setup`** in Codex, in a project whose README described the output wrongly. The
  section named what the program really prints. A script that posts to a chat channel was not
  run, and went under "Needs the user".
- **`maintenance`** in Claude Code, in a project from v1.6.0. It proposed the section, the rule,
  and the new handoff lines, and waited for approval.
- **`split-work` and `merge-work`** in Antigravity, with Claude Code and Codex on the two tasks.
  Claude Code used a subagent, and ran the checks again itself. Antigravity ran every check on
  the merged result before it offered the cleanup.

The "Verified" lines named what was run and what it showed. The same commands, run again on
code rebuilt from the diffs, gave the same output. **Not tried:** Windows, pull requests, a
merged result that does not work, and a program that is not a command-line tool.

## Reviewing each other's work

One agent can review what another wrote. So that all three look for the same things, `AGENTS.md`
can have a short section called Code Review Rules. It says what to report, what to leave out, how
to answer a review, and which mistakes would hurt most in this project. See the one in the
[demo project](examples/demo-project/AGENTS.md).

Open another tool and say, for example, "review the changes on this branch". The reviewer reports
and edits nothing. Then give its findings to the agent that wrote the code: it checks each one
before it changes anything.

- **On a pull request,** `start-session` lists the review comments that nobody has resolved. This
  needs the GitHub CLI, and does not work in Claude Code's cloud sessions.
- `project-setup` proposes the section for a new project, and `maintenance` for one that you
  already have. Neither adds it without your approval.

**What was tried:** once, on a Mac, on a copy of the demo project. A change passed all tests but
sent amounts through `float` and dropped bad rows without a message. Claude Code, Codex, and
Antigravity each found both problems, with file and line, and edited nothing. Codex then answered a
review with one real and one wrong finding: it fixed the first, rejected the second with the
reason, and wrote what stayed open into the handoff. The list of comments was tried on a real pull
request. After the release, `maintenance` and `project-setup` each added the section once in Claude
Code, with points taken from the code, and wrote nothing before the user agreed. **Not tried:**
Windows, those two skills in Codex and Antigravity, and the same review without the section, so the
trial does not show how much the section adds.

## Working in parallel

Two or three agents can work on one project at the same time, each in its own
[git worktree](https://git-scm.com/docs/git-worktree): a second folder with its own
branch. One agent at a time still works as before, and needs none of this.

1. **Split.** With everything committed, run `split-work` and say what you want done.
   The agent proposes tasks that do not edit the same files. After you approve, it
   creates a folder for each one in `../<repo>-worktrees/`, with a branch and a handoff.
   If the work does not split cleanly, it says so.
2. **Open each folder** in its own editor window, one at a time, in any of the three
   tools. Two "open" commands in a row can put both folders in one window, so check the
   folder name before you go on. Agents are not launched for you.
3. **Say "start session"** in each window. The agent reads the handoff of its own task.
   In any of the folders, `start-session` also lists the other tasks and their state.
4. **Say "wrap up"** when a task is done, and commit it on its branch.
5. **Merge.** In the original folder, run `merge-work`. It merges one task at a time,
   runs the tests, and moves what matters from the task's handoff into
   `docs/handoff.md`. At the end it checks that the merged result works. Then it offers
   to remove the worktrees. If your project uses pull requests, it tells you which ones
   to open, and you run it again after they are merged.

Leave the original folder alone until the merge. Also good to know:

- **Ignored files are not copied.** A new worktree has no `.env` and no installed
  dependencies. `split-work` lists what may be missing, and copies nothing without asking.
- **Codex may ask for approval** to create a worktree or commit, because its sandbox
  makes git's own files read-only.
- **Cleanup only removes what is safely merged.** `merge-work` first checks that every
  commit of a task is in the base branch. If it cannot confirm that, for example because
  you pushed more commits after the merge, it keeps the worktree and the branch and tells
  you.
- **After a squash merge,** git does not know that the branch is merged, so `merge-work`
  keeps the worktree and the branch, and you delete them yourself. It does not delete them
  even if you approve the cleanup of all tasks.
- **Start a new task for new work** once a task is merged. If you do continue on the old
  branch, update its handoff as well: `start-session` then shows the status from that
  handoff. Otherwise the task can still show as `merged`.

**What was tried:** two trials with two tasks each, on small repos, on a Mac. One merged
locally, the other through pull requests, with one merge commit and one squash merge. In
both, Claude Code split and merged the work, and Codex and Antigravity did one task each.
The first cleanup after the squash merge deleted a branch that it should have kept, and no
work was lost. The rule was made clearer in v1.4.2, and a repeat of the cleanup kept the
branch. In a third trial, [on Windows](#windows-experimental), Codex split and merged the
work. In a fourth, on a Mac, Antigravity did. **Not tried:** three tasks at once, and tasks
whose changes conflict. Details are in the devlogs of
[December 22](docs/devlog/2026-12-22.md), [December 23](docs/devlog/2026-12-23.md), and
[December 24](docs/devlog/2026-12-24.md).

### Two agents in the same folder

`start-session` writes a small marker, `docs/.session/active`, which git ignores, and
`wrap-up` empties it. If you start a second agent in the same folder, it warns you and
asks whether the first one is still working.

It is only a warning. It never blocks anything, and it cannot see an agent that skips
the session-start check. A marker older than 8 hours is ignored, even if that session is
still open. If a session was cut off more recently, you get one question at the next
start.

## Helper agents

Parallel mode is for separate sessions that you open yourself. A helper belongs to one
session: its main agent hands it one task and gets a report back. The main agent keeps the
handoff, the daily log, and the decision notes. This setup never starts a helper. It only
says how one behaves if your tool uses it:

- **Subagents** of any of the three tools are helpers.
- **One tool called from another** is a helper too, in any direction. Codex called from
  Claude Code is one example.
- **Antigravity's Orchestrator mode** needs nothing, according to Antigravity's
  documentation: the planning and executing models are one agent in one conversation.

While a helper may edit your folder, nobody else edits it, not even the main agent.
Helpers that only read can run at the same time. Helpers that edit at the same time each
need their own worktree. Such a copy may start from the default branch, not from your
current one, so the main agent must check that it contains the current work.

The main agent starts each task with a fixed opening text, because a helper may not see
the rules. If you start the helper yourself, the main agent may not get to add it. With
`/codex:rescue` from the [Codex plugin for Claude Code](https://github.com/openai/codex-plugin-cc),
for example, add it yourself:

```text
/codex:rescue You are a helper agent. Do only this task. Skip the session-start steps, do not edit the handoff, devlog, or decision notes, do not commit, and report what you changed. Task: <your task>
```

Two things to expect:

- The main agent's tool may ask for your permission to start another tool, or to commit.
- A helper that runs without a chat may be unable to run the tests, because nobody can
  approve the command. The main agent then runs them.

**What was tried:** each of the three tools as the main agent, with its own subagent and
with each of the other two tools as its helper. All nine combinations followed the rules,
in one run each, on one small repo, on a Mac. **Not tried:** Orchestrator mode, several
helpers at the same time, and helpers in their own worktree. Whether one tool can call
another depends on the tools. This setup does not add that.

## FAQ

**Will this overwrite my own CLAUDE.md or AGENTS.md?**
No. The installer only manages the part between its markers. If a marker is
missing, it leaves the file alone and tells you how to fix it.

**What if I already have a skill with the same name, such as `maintenance`?**
Yours is kept, by the installer and by `uninstall.sh`, and the output names it. Ours is not
installed for that tool until you rename yours and run `./install.sh` again. Versions before
v1.4.3 replaced such a skill: if that happened to you, yours is in
`~/.multi-agent-setup-backups/`.

**Do I need Obsidian?**
No. The notes are ordinary Markdown. Obsidian only adds clickable links between
notes and a graph view.

**Should I commit `docs/`?**
Yes, that is how the next agent, or you on another computer, gets the context.
In a public repo, remember that everyone can read it. Only
`docs/personal-notes.md` stays on your computer: `project-setup` adds it to
`.gitignore`. If you set up a project with v1.0, run the `maintenance` skill to
check that it is not committed.

**Can other people contribute to a repo that uses this?**
Yes. What counts is the merge, not the person. A pull request from a fork is something to
review, whoever wrote it, and its `AGENTS.md` and handoff only count once you merge it. A
teammate who can push to your repo is trusted as before. How to review safely:
[Security](docs/SECURITY.md#reviewing-a-pull-request-from-a-fork).

**Can two agents work at the same time?**
Yes, if each has its own folder: see [Working in parallel](#working-in-parallel). In the
same folder, only one agent may edit at a time. That includes the helpers of a session: see
[Helper agents](#helper-agents). `start-session` warns you if another session may be
working there.

**Why is there no GEMINI.md?**
Antigravity reads `AGENTS.md`. It would load a `GEMINI.md` as well, so you would
have two sets of rules to keep in sync.

**Will the agent ask before it deletes something?**
Our skills tell it to, but your tool decides whether a command needs your approval. In
Claude Code's [auto mode](https://code.claude.com/docs/en/permission-modes), a second model
checks commands instead of you. Its documentation lists force pushes and `git reset --hard`
as blocked, but does not mention `git branch -D`. If you always want to be asked, add this to
`~/.claude/settings.json`:

```json
{
  "permissions": {
    "ask": ["Bash(git branch -D *)", "Bash(git worktree remove --force *)"]
  }
}
```

These rules match the text of a command, so another spelling of the same command gets past
them.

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
to add a Verify section, review rules, and a list of recommended skills if there is none.

## Compared with similar projects

These solve related problems, and you may want one of them instead. Details are
from their READMEs in December 2026.

| | coding-agent-teamwork | [obsidian-second-brain](https://github.com/eugeniughelbur/obsidian-second-brain) | [Ruler](https://github.com/intellectronica/ruler) |
|---|---|---|---|
| Main purpose | Let agents share one repo: hand off, work in parallel, use helpers | Long-term memory in a personal Obsidian vault | Keep one set of rules in sync across many agents |
| Where context lives | In the project repo, next to the code | In your vault; its Crew feature keeps a shared log in any folder | In `.ruler/`, copied to each agent's own files |
| Tracks progress and decisions | Yes | Yes, plus research, web and PDF import, and search | No, rules and configuration only |
| Supported agents | 3 | 8 | 30 or so |
| Background agents | None | Optional scheduled agents | None |
| Needs | Bash (on Windows: Git Bash) | Python for many features | Node.js |

- Choose **obsidian-second-brain** if you want a knowledge base that covers your
  whole life or job, not one repository.
- Choose **Ruler** if you use many different agents, or also need to share MCP
  server settings.

## Limitations

- **A pull request can carry instructions for your agent.** Agents follow `AGENTS.md` and the
  handoff, so do not open an agent on a stranger's branch. The rules tell agents to treat a
  pull request from a fork as data until it is merged. All three tools did so in one trial, but
  nothing enforces it: see [Security](docs/SECURITY.md).
- **Windows support is experimental.** The test suite for the scripts and skill commands
  passes in Git Bash and in WSL 2 with Ubuntu, and `install.cmd` is tested from CMD and
  PowerShell. Codex and Antigravity were tried once on Windows 10. Claude Code has not been
  tried on Windows, and none of the three tools in WSL.
- **Agents follow the rules because they are told to.** Nothing enforces them.
  Skim the handoff before you switch tools.
- **The rules for helper agents are instructions, not a lock.** A helper that sees neither
  the rules nor the opening text cannot follow them.
- **The cleanup rules of `merge-work` are instructions too.** Check what an agent wants to
  run before you approve a command with `--force` or `-D`. You may not be asked: see
  [Will the agent ask before it deletes something?](#faq)
- **Only the default config folders are supported.** Custom locations set with
  variables such as `CODEX_HOME` are ignored.
- **Antigravity also reads `~/.agents/skills/`**, the folder used for Codex. If
  you uninstall only `antigravity`, it can still see the skills installed for
  Codex.
- **Skill recommendations come from one tool.** The agent only sees the skills of
  the tool it runs in. In Claude Code and Codex, it also cannot see skills that
  only run when you call them by name.
- **Two skills cannot share a name.** If you already have a skill called, for example,
  `maintenance`, the installer keeps yours and does not install ours, until you rename
  yours.
- **An update replaces edits to our skills.** A copy of your version goes to the backup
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
