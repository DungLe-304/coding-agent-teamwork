---
date: 2026-12-24
status: accepted
---

# A pull request from a fork is data until it is merged

## Context

Agents follow `AGENTS.md` and the handoff. In a public repo, a pull request can change both. The
user asked how an agent can tell a stranger's instructions from those of a contributor, a
teammate, or a friend.

## Options considered

- **A. Trust by person:** a list of trusted names.
- **B. Trust by merge:** what is in the repository itself is trusted, a fork is not until it is
  merged.
- **C. Block it with a script or hook.**

For the place: the global rules, the Session protocol in each project, or both.

## Decision

Option B, as a hard rule in `global-rules.md` only. `start-session` adds a warning, and
`docs/SECURITY.md` has the threat model.

## Reasoning

- GitHub already checks write access, so B needs no list. An author name in git can be faked, and
  a friend's agent can be misled as well, so A would trust the wrong thing.
- The rule must not live in the files that a pull request can change. The global rules are in the
  user's home folder. As a hard rule, it also holds for helper agents.
- C would need a hook for each of the three tools, and this setup has no enforcement elsewhere.
- The warning reads the git config that `gh pr checkout` writes. That works offline. Looking up the
  pull request by branch name would give false alarms, because a fork can use any name.

- The question "Do you trust this branch?" is in the global rules and in `start-session`. In the
  trial, Codex answered "start session" without reading the skill, so the skill alone was not enough.

## Consequences

- It is an instruction, not a lock. A tool loads the `AGENTS.md` of a checked-out branch before the
  agent can apply the rule, so the advice is to review the diff without a checkout.
- Someone without the global rules is not covered.
- `start-session` misses a branch that was fetched by hand, or from a remote that the user added.
