---
date: 2026-12-24
status: accepted
---

# Install in cloud sessions through a setup script

## Context

Claude Code's cloud sessions do not read `~/.claude/` on the user's computer. A project's
`AGENTS.md` still names `start-session` and the other skills, so an agent there looks for
skills that it does not have. Seen in a cloud session of this project.

## Options considered

- **A. A setup script in the cloud environment** clones this repo and runs `install.sh`.
- **B. Commit the skills to each project,** in `.claude/skills/`.
- **C. Turn on each skill in the user's claude.ai account.**

## Decision

Option A, described in the README. No new file in users' projects, and no change to
`install.sh`.

`start-session` also handles what is different there: a clone without tags, and a `gh` that
cannot run `gh pr`. It checks the result of the commands and not whether it is in the cloud,
so the same fallbacks work in any other place with these limits. `wrap-up` checks
`CLAUDE_CODE_REMOTE`, because nothing else shows that the machine is temporary.

## Reasoning

- A keeps one source for the skills, and uses the script that is already tested.
- B was rejected because every project would get a copy that can become outdated. Codex and
  Antigravity would also need copies in `.agents/skills/`.
- C was rejected because the user has to update seven skills by hand, and the global rules
  are not included.

## Consequences

- Each user sets up their own environment once.
- Parallel mode stays local: a cloud session does not see the worktrees of other tasks.
- The setup script has not been tried in a real cloud environment yet.
