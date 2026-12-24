---
date: 2026-12-24
status: accepted
---

# A Verify section in AGENTS.md

## Context

The handoff only had a test status, such as "3 tests pass". The next agent could not tell
whether anyone had seen the change work. The idea comes from a post by Boris Cherny, who
gives Claude Code a skill per project that checks a change from start to finish.

## Options considered

- **A. A Verify section in the project's `AGENTS.md`.**
- **B. A `verify` skill in each project.**
- **C. An eighth skill in this setup,** installed for every project.

For the result: new lines under "Test/build status" in the handoff, or a new section.

## Decision

Option A, approved by the user, with three lines under the existing "Test/build status":
Tests, Verified, and Not verified.

## Reasoning

- All three tools already read `AGENTS.md`. There is nothing to install or copy.
- B needs two copies, because Claude Code reads `.claude/skills/` and the other two tools
  read `.agents/skills/`.
- C would hide the `/verify` skill that comes with Claude Code, in every project.
- An empty line in a template is harder to skip than a sentence in the rules.
- A new handoff section would make the handoffs and templates of older projects incomplete.

## Consequences

- `AGENTS.md` gets a few lines longer. A long check goes into `docs/verify.md`.
- It is an instruction, not a lock. An agent can still claim that it verified something.
- Being unable to verify never blocks a handoff. Otherwise a session that runs out of usage
  could not be handed over.
- A project without a Verify section works as before.
