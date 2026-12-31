# Guide

The details behind the [README](../README.md): how each way of working goes step by step, and
what to watch out for.

## Handing off

1. **While an agent works,** it updates `docs/handoff.md` after each finished step and marks it
   `in progress`.
2. **Say "wrap up"** when you stop. The agent runs the quick tests and checks, writes a complete handoff
   marked `wrapped up`, adds to the daily log, and suggests a commit. It commits only if you ask.
3. **Commit.** Another tool on the same computer also sees files that are not committed, but another
   computer or a cloud session does not, so push as well before you go there.
4. **Say "start session"** in the next tool. The agent reads the handoff and compares it with git. It
   replies with three points on where things stand, what is not verified, and a proposed next step, and
   then waits for your go-ahead. If the handoff is longer than 8,000 bytes, it says so, and the next "wrap up"
   leaves out old results. They stay in the daily log.

**If a session stopped without "wrap up",** the next agent sees that the handoff is `in progress`, or finds
changes in git that the handoff does not mention. It tells you, asks whether the other agent is still
working, and looks at the changes before it continues.

What was tried, and what was not: [Trials](trials.md#a-real-handoff).

### A reminder before an agent stops

Agents sometimes forget to update the handoff. So a small hook runs each time an agent is about to stop. If
files outside `docs/` have uncommitted changes that are newer than the handoff, it tells the agent to update the handoff
if a step is finished. The agent then continues for one more turn, which uses a few tokens, and repeats its answer.

- **It reminds, and blocks nothing.** The same changes cause one reminder only, and a project without a
  handoff causes none.
- **It cannot help if a session is cut off,** for example when you run out of usage or press Stop. It
  also misses changes that are already committed: `start-session` finds both.
- **Claude Code** runs it after `start-session` was used, until the session ends.
- **Codex** skips it until you approve it once: type `/hooks` in the Codex CLI, and approve the one that runs
  `remind-handoff.sh`. "Trust all" would also approve the hooks of other tools. The file is `~/.codex/hooks.json`.
- **Antigravity** runs it in every session. The file is `~/.gemini/config/hooks.json`.
- **If you already have such a file,** it is not changed. The installer tells you which entry to copy into it.
- **On Windows,** it is not installed for Codex and Antigravity.
- **To turn it off,** disable it with `/hooks` in Codex, or add `"enabled": false` to its entry in Antigravity's file. In
  Claude Code, `"disableAllHooks": true` in your settings turns off all hooks.
- **`./uninstall.sh` removes it,** with a backup. If the file has other content too, such as another tool's hook, the
  file is not changed, and the output tells you which entry to remove yourself.

What was tried, and what was not: [Trials](trials.md#the-reminder-before-an-agent-stops).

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
   `docs/handoff.md`. If the tests fail, it undoes that merge, writes the failing test into
   `docs/handoff.md`, and stops. At the end it checks that the merged result works. Then it offers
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

What was tried, and what was not: [Trials](trials.md#working-in-parallel).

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

What was tried, and what was not: [Trials](trials.md#helper-agents).

## Seeing a change work

Tests can pass while the program does not work. So `AGENTS.md` can have a short Verify
section, which tells every agent how to see a change work the way a user would. This is the
one in the [demo project](../examples/demo-project/AGENTS.md):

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

What was tried, and what was not: [Trials](trials.md#seeing-a-change-work).

## Reviewing each other's work

One agent can review what another wrote. So that all three look for the same things, `AGENTS.md`
can have a short section called Code Review Rules. It says what to report, what to leave out, how
to answer a review, and which mistakes would hurt most in this project. See the one in the
[demo project](../examples/demo-project/AGENTS.md).

Open another tool and say, for example, "review the changes on this branch". The reviewer reports
and edits nothing. Then give its findings to the agent that wrote the code: it checks each one
before it changes anything.

- **On a pull request,** `start-session` lists the review comments that nobody has resolved. This
  needs the GitHub CLI, and does not work in Claude Code's cloud sessions.
- `project-setup` proposes the section for a new project, and `maintenance` for one that you
  already have. Neither adds it without your approval.

What was tried, and what was not: [Trials](trials.md#reviewing-each-others-work).

## Windows (experimental)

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

WSL also works: clone the repo and run `./install.sh` inside it, as on Linux. An install in
WSL and one in Windows do not see each other.

What was tried, and what was not: [Trials](trials.md#windows-experimental).

## Claude Code in the cloud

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

What was tried, and what was not: [Trials](trials.md#claude-code-in-the-cloud).

## More questions

**Will this overwrite my own CLAUDE.md or AGENTS.md?**
No. The installer only manages the part between its markers. If a marker is
missing, it leaves the file alone and tells you how to fix it.

**Why is there no GEMINI.md?**
Antigravity reads `AGENTS.md`. It would load a `GEMINI.md` as well, so you would
have two sets of rules to keep in sync.

**What if I already have a skill with the same name, such as `maintenance`?**
Yours is kept, by the installer and by `uninstall.sh`, and the output names it. Ours is not
installed for that tool until you rename yours and run `./install.sh` again. Versions before
v1.4.3 replaced such a skill: if that happened to you, yours is in
`~/.multi-agent-setup-backups/`.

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
[Security](SECURITY.md#reviewing-a-pull-request-from-a-fork).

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

**Codex does not start a skill when I describe what I want. Why?**
Since version 0.176.0, Codex CLI shows the model only the
[names of your skills](https://learn.chatgpt.com/docs/build-skills), not their descriptions. If you have
very many skills, it also leaves some out and warns "Exceeded skills context budget". So the global rules
name the usual phrases, such as "where were we", "hand off", and "log this decision", and the folder
with these skills. For anything else, call the skill by name, such as `$maintenance`. For other skills
that Codex leaves out, disable the ones you do not need, or raise `skills.max_context_tokens`.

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
  nothing enforces it: see [Security](SECURITY.md).
- **Windows support is experimental.** The test suite for the scripts and skill commands
  passes in Git Bash and in WSL 2 with Ubuntu, and `install.cmd` is tested from CMD and
  PowerShell. Codex and Antigravity were tried once on Windows 10. Claude Code has not been
  tried on Windows, and none of the three tools in WSL.
- **Agents follow the rules because they are told to.** Nothing enforces them. The
  [reminder](#a-reminder-before-an-agent-stops) is not a lock either.
  Skim the handoff before you switch tools.
- **The rules for helper agents are instructions, not a lock.** A helper that sees neither
  the rules nor the opening text cannot follow them.
- **The cleanup rules of `merge-work` are instructions too.** Check what an agent wants to
  run before you approve a command with `--force` or `-D`. You may not be asked: see
  [Will the agent ask before it deletes something?](#more-questions)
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
