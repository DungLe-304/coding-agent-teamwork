---
date: 2026-12-22
status: accepted
---

# Leave push, CI, and release status out of the handoff

## Context

Pushing or releasing after a wrap-up led to another handoff commit, which had to be
pushed as well. There were three causes:

- The handoff recorded things that change without a commit, such as "waiting for
  review". `9fdd01f` needed `26b5399` to correct it.
- The milestone rule asked for an update after each finished step, including a push.
- A release commit made after the wrap-up set the handoff back to `in progress`.

## Options considered

- **A. Leave out what git and GitHub already know,** and look it up at session start.
- **B. Describe the state after the push,** as if it had already happened.
- **C. Wrap up last:** push or release first, then commit the handoff.

## Decision

Option A. Pushing, merging, tagging, and releasing are not milestones, and
`start-session` checks their status. In addition:

- If a failure needs a fix, the handoff lists the fix as a next step, naming the
  failing test or file.
- A next step that depends on a push or release includes a check, such as "Release
  v1.2, unless `git tag` already lists it".
- For a release, the wrap-up goes into the release commit.
- `gh` is optional. Without it, `start-session` says in one line that it skipped pull
  request and CI status.
- After a squash merge, the stale check prints a note instead of the "history was
  rewritten" warning. It does so when the handoff is committed in the current history
  but was written on a different branch.

## Reasoning

A file cannot stay correct about something that changes without a commit.

- B was rejected because the handoff is wrong if the push, CI, or release fails, or
  never happens.
- C was rejected because it always adds the extra commit that this should avoid.

## Consequences

- Without `gh`, pull request and CI status must be looked up on GitHub.
- After a squash merge, `start-session` cannot tell whether the branch had commits
  after its last handoff update, because they are all in one commit. The note says
  that the handoff may not cover them. We chose not to try to detect this.
- If a branch is rebased and then merged, or left for another branch, the check also
  prints the note instead of the warning. Git cannot reliably tell this apart from a
  squash merge. Rewriting the current branch still gives the warning.
- `start-session` does not fetch, so ahead/behind is as of the last fetch.
- Existing projects get the rules from the global rules, and the new Session protocol
  lines through `maintenance`.
