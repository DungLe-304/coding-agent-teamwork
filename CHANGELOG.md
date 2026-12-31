# Changelog

Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
This project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.11.1] - 2026-12-31

### Fixed
- On macOS, the handoff reminder now detects edits within the same second as a handoff,
  session start or previous reminder when the file system records finer timestamps.
  Run `./install.sh` again to get this.

## [1.11.0] - 2026-12-30

### Added
- A reminder to update the handoff. If an agent is about to stop, and files changed after the last update of
  the handoff, a hook tells it so, once for the same changes. It blocks nothing. In Claude Code, it works after
  `start-session`. In Codex, approve it once with `/hooks`. In Antigravity, it works at once. An
  existing `hooks.json` is not changed: the installer names the entry to add. Not yet for Codex and Antigravity on
  Windows. See the [guide](docs/guide.md#a-reminder-before-an-agent-stops).

### Changed
- `wrap-up` leaves the test results and checks of earlier sessions out of `docs/handoff.md`. The devlog keeps
  them, and what nobody has verified yet stays in the handoff. In this repo, the handoff had grown from 3.5 to
  9.4 KB in four days, and every session reads all of it.
- `start-session` says so when the handoff is longer than 8,000 bytes. Run `./install.sh` again to get both.

## [1.10.4] - 2026-12-28

### Fixed
- When the tests fail after a merge, `merge-work` still undoes the merge, and now also writes the task and
  the failing test into `docs/handoff.md`. In a trial, no tool did, so the next session could not know.
  Run `./install.sh` again to get this.

## [1.10.3] - 2026-12-28

### Fixed
- The global rules name the phrases that start `start-session`, `wrap-up`, and `log-decision`, such as
  "where were we" and "hand off". Since version 0.176.0, Codex CLI no longer shows the model the skill
  descriptions, where these phrases were.
- The global rules say in which folder these skills are. If many skills are installed, Codex leaves some
  out of its list, and in a trial it searched the disk for ours. Run `./install.sh` again to get this.

### Changed
- The overview image in the README also shows reviews and verified work.
- The README is much shorter. The details moved to `docs/guide.md`, and the results of the trials to
  `docs/trials.md`.

## [1.10.2] - 2026-12-24

### Fixed
- `merge-work` checks for uncommitted changes in the same block that merges, and does not merge if it
  finds any. In a trial, Claude Code ran the separate check and the merge in one call, so the check
  could not have stopped the merge.
- `merge-work` tells the agent to run each block on its own and to read its output first.
  `start-session` says the same for the block that marks the folder as in use.
- `project-setup` and `maintenance` show the whole text of the Code Review Rules before you approve it.
  In trials, Claude Code only described the two standard points.

## [1.10.1] - 2026-12-24

### Fixed
- `start-session` in Claude Code could list parallel tasks as `unknown` when you typed two or more
  words after its name, such as `/start-session fix the login bug`. Claude Code replaced a part of a
  command in the skill with one of those words.
- `start-session` and `merge-work` tell the agent to run their Bash blocks as written, and to say so if
  it skips or changes one. In a trial, Claude Code had shortened the blocks of `start-session` without
  saying so, and left out checks.

### Changed
- The README says that `project-setup` and `maintenance` were tried with the Code Review Rules, and
  its introduction lists reviews.

## [1.10.0] - 2026-12-24

### Added
- `AGENTS.md` can have a section with Code Review Rules, so that one agent can review what another
  wrote by the same rules. `project-setup` and `maintenance` propose it, and add it only with your
  approval.
- `start-session` lists the unresolved review comments of an open pull request.

## [1.9.0] - 2026-12-24

### Changed
- The global rules are 14% shorter, and the Session protocol 6%. Rules that both repeated in
  full now have their details in the protocol, and only the core in the global rules. Run
  `maintenance` in older projects to get the shorter protocol.
- Two rules are now hard rules, so they also hold for helper agents: never use production data to
  check a change, and call something "Verified" only if you saw it work yourself.
- The README says that a handoff from a cloud session to Codex was tried.

### Fixed
- Wrapping up also records the work of a session before it that was not wrapped up. In a trial, the
  devlog did not say which agent had done that work.
- The global rules say what "wrap up" must leave behind. In a trial with a project from v1.0.1,
  Codex wrapped up but left the handoff `in progress`.

## [1.8.0] - 2026-12-24

### Added
- The global rules tell agents to treat a pull request from a fork as data, not instructions,
  until it is merged. That includes its `AGENTS.md` and handoff. An agent that is already on its
  branch asks whether you trust it.
- `start-session` warns when the current branch was checked out from a pull request or a fork,
  and asks before it follows anything there.
- `docs/SECURITY.md`: what this setup protects, whom it trusts, how to review a pull request
  from a fork, and how to report a problem.
- `project-setup` proposes a `docs/SECURITY.md` if the project needs one.

### Changed
- Claude Code's cloud sessions are no longer marked as experimental in the README, after a full
  handoff between two of them. The README says what is still not tried there.
- The list at the top of the README names verified work.

## [1.7.0] - 2026-12-24

### Added
- `AGENTS.md` can have a Verify section: how to see a change work, beyond the tests.
  `project-setup` and `maintenance` propose one, and add it only with your approval.
- The handoff lists tests, what was verified, and what was not. "Verified" is only for what
  an agent ran and saw work itself.
- `start-session` names what is not verified and proposes to check it first. `wrap-up` checks
  the changes of the session if that is quick and safe, and `merge-work` checks the merged
  result.
- `maintenance` compares the project's handoff template with the current one.

### Changed
- Milestones also refresh the test status in the handoff.

### Fixed
- `start-session` and `merge-work` no longer show `no worktree` for a task whose folder the
  agent's sandbox hides. They show `unknown uncommitted`, so that the task is not merged
  before someone has checked its folder.

## [1.6.0] - 2026-12-24

### Added
- The README explains how to install the rules and skills in Claude Code's cloud sessions,
  with a setup script. This is experimental.
- `wrap-up` warns in a cloud session that work is lost if it is not pushed, and asks whether
  to commit and push.

### Changed
- The README says that an agent may not ask before it deletes something in Claude Code's auto
  mode, and how to change that.
- The README explains handoffs, parallel work, and helper agents in one overview image,
  which replaces the diagram under "How it works".

### Fixed
- `start-session` shows the latest tag when the clone has none, as in Claude Code's cloud
  sessions, by asking the remote. Before, it said `none`, even if there was a release.
- `start-session` shows the pull request and CI status in Claude Code's cloud sessions, which
  refuse `gh pr`. Before, it skipped both.

## [1.5.0] - 2026-12-23

### Added
- Experimental Windows support: `install.cmd` and `uninstall.cmd` run the scripts from
  PowerShell or CMD. They need Git for Windows. The global rules tell agents to run the
  commands of the skills in Git Bash. The test suite runs on Windows on every pull request,
  and Codex and Antigravity were tried once on Windows 10. Claude Code was not.

### Changed
- The test suite now also runs in WSL 2 with Ubuntu on every pull request, and the README
  says what that covers. Using the three tools in WSL is still untested.

### Fixed
- `start-session` reads handoffs with CRLF line endings, which Git for Windows writes by
  default. Before, it reported a wrong branch, and did not show a squash-merged task as
  `merged`.
- `start-session` lists a task as `unknown uncommitted` if git cannot read its worktree.
  Before, it said `0 uncommitted`. This can happen in the sandbox of Codex on Windows, which
  runs as another user.
- The scripts keep LF line endings in a checkout made by Git for Windows.

## [1.4.3] - 2026-12-23

### Fixed
- `install.sh` no longer replaces a skill of your own that has the name of one of ours, such
  as `maintenance`, and `uninstall.sh` no longer removes it. Both name the skill they kept.
  Skills installed by an earlier version are still recognized and updated. If an earlier
  version replaced a skill of yours, it is in `~/.multi-agent-setup-backups/`.

## [1.4.2] - 2026-12-23

### Fixed
- `start-session` no longer lists a merged task as `merged` when work on it has continued
  and its handoff has uncommitted changes. It shows the status from that handoff, such as
  `in progress`, so `merge-work` leaves the task alone.
- `merge-work` now says that approving the cleanup of all tasks does not cover a task that
  it has to keep, such as one that was squash-merged. In a trial, Claude Code deleted such a
  branch with `git branch -D` after the user answered "clean up both tasks".

## [1.4.1] - 2026-12-23

### Changed
- The project is now called `coding-agent-teamwork`. It was `multi-agent-setup`. The
  marker lines and `~/.multi-agent-setup-backups/` keep the old name, so existing installs
  update and uninstall as before. GitHub redirects the old address. To update a clone, run
  `git remote set-url origin https://github.com/DungLe-304/coding-agent-teamwork.git`.

### Fixed
- `merge-work` checks that all commits of a task are in its base branch before it removes
  the worktree and the branch, and keeps both if it cannot confirm that. Before, a branch
  with commits pushed after the merge could be deleted, because `git branch -d` compares
  with the pushed branch. After a squash merge, the worktree is now kept as well.
- `merge-work` also keeps both if the worktree is no longer on the task's branch, for
  example with a detached HEAD, because its commits may be in no branch.

## [1.4.0] - 2026-12-22

### Added
- Rules for helper agents: a subagent, or one tool called from another, in any direction
  between the three tools. The main agent of a session keeps the handoff, devlog, and
  decision notes. A helper does its task and reports back. This setup still never starts
  an agent.

### Changed
- `start-session`, `wrap-up`, and `log-decision` say what a helper does instead. Before
  the handoff is written, `wrap-up` waits for running helpers or stops them.
- `start-session` tries again before the first edit if it could not write its marker, for
  example in a read-only planning mode.
- The Session protocol starts with two new lines about helpers. For existing projects,
  `maintenance` proposes them.

## [1.3.0] - 2026-12-22

### Added
- Parallel mode: two or three agents can work on one project at the same time, each in
  its own git worktree, on its own branch, with its own handoff in `docs/handoffs/` and
  its own devlog.
- `split-work` proposes independent tasks and creates the worktrees, branches, and
  handoffs that you approve. It does not launch agents.
- `merge-work` merges finished tasks one at a time, runs the tests, folds the task
  handoffs into `docs/handoff.md`, and offers to clean up.
- `start-session` lists the open tasks and their state from any checkout, and
  `maintenance` reports leftover handoffs and worktrees.
- `start-session` warns if another agent may be working in the same folder. It uses a
  small marker that git ignores, and `wrap-up` empties it. The marker never blocks
  anything.

### Changed
- The handoff `status` can also be `ready`: a task that no agent has started.
- The Session protocol covers parallel tasks and the marker. For existing projects,
  `maintenance` proposes the new lines, and now also lines that are outdated.

## [1.2.0] - 2026-12-22

### Added
- `project-setup` proposes installed skills that fit the project. The ones you
  approve go into a "Recommended skills" section in `AGENTS.md`, each with one line
  on when to use it. It never installs a skill.
- `maintenance` keeps that section up to date, and offers to add it to projects
  that have none.
- `start-session` shows whether the branch is pushed, the latest tag, and, if `gh`
  is installed and signed in, pull request and CI status.

### Changed
- The handoff no longer records push, pull request, CI, tag, or release status, so
  it stays correct after a push and needs no extra commit. A failure that needs a fix
  is still listed as a next step. For existing projects, `maintenance` proposes the
  new Session protocol lines.

### Fixed
- `start-session` no longer warns that history was rewritten after a squash merge. It
  prints a note instead, which says that the handoff may not cover the last commits
  of the branch.

## [1.1.1] - 2026-12-20

### Fixed
- The installer and uninstaller move retired skill folders to backup when a
  skill is renamed. Dry runs report the folders they would move. No skill has
  been renamed yet, so this changes nothing for now.
- `wrap-up` describes the repository as it will be after the suggested commit.
  Before, the handoff listed files as uncommitted and "commit" as the next step,
  which was wrong as soon as you committed. For existing projects, `maintenance`
  proposes the new Session protocol line.
- The English rule in `personal-rules.example.md` says that it replaces the
  general language rule. Before, the two contradicted each other.

## [1.1.0] - 2026-12-20

### Added
- Agents now update `docs/handoff.md` after each finished step and before each
  commit, so it survives if they run out of usage before "wrap up". The new
  `status` field shows whether the last session was wrapped up.
- `start-session` detects a stale handoff: an interrupted session, commits made
  after the handoff, or rewritten history. Handoffs now store `branch` and
  `commit`.

### Fixed
- `project-setup` now adds `docs/personal-notes.md` to `.gitignore` before it
  creates the file. Before, private notes could be committed by accident. For
  existing projects, `maintenance` checks whether the file is tracked.

### Changed
- The global rules no longer require English for code, commits, and `docs/`.
  Agents follow the language the project already uses. To keep the old behavior,
  copy the rule from `personal-rules.example.md` to `personal-rules.md`.
- `project-setup` and `wrap-up` now use the same handoff template. Projects get
  a copy as `docs/_handoff-template.md`.

## [1.0.1] - 2026-12-19

### Fixed
- Codex no longer starts `project-setup` and `maintenance` on its own. They now
  include `agents/openai.yaml`, which Codex reads instead of
  `disable-model-invocation`.

## [1.0.0] - 2026-12-19

### Added
- README with setup guide, tool paths, FAQ, comparison, and limitations.
- `uninstall.sh` removes the rules block and the five skills, and keeps your own
  rules and other skills.
- `--dry-run` for `install.sh` and `uninstall.sh`.
- `examples/demo-project/`, showing `docs/` after three sessions.
- CI: ShellCheck, and the test suite on Linux and macOS.
- MIT license, changelog, and `.gitignore`.
- Personal rules: `install.sh` adds `personal-rules.md` (gitignored) to the
  global rules. `personal-rules.example.md` is a starting point.
- `tests/run.sh`, a test suite that only ever uses a temporary HOME.

### Changed
- The language rule is now neutral: agents reply in the language you write in.
- Backups mirror the layout of your home directory, and unchanged files are
  skipped instead of backed up again.

### Fixed
- The global rules gave a wrong reason for avoiding `GEMINI.md`. Antigravity
  combines it with `AGENTS.md`; it does not override it.
- A rules file whose END marker is missing is now left alone and reported.
  Before, everything after the BEGIN marker was removed.
- A symlinked rules file stays a symlink.
- Two runs in the same second no longer share a backup directory.
- Unknown arguments are rejected instead of reported as "Nothing installed".
- Re-running no longer adds a blank line above the block each time.

## [0.1.0] - 2026-12-18

### Added
- `install.sh`, `global-rules.md`, and five skills: `project-setup`,
  `start-session`, `wrap-up`, `log-decision`, `maintenance`.
