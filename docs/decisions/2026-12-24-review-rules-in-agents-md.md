---
date: 2026-12-24
status: accepted
---

# Review rules in AGENTS.md

## Context

Any of the three tools can review what another wrote, but nothing said what to look for or how to
answer a review. The user chose this as the next feature.

## Options considered

- **A. A section in the project's `AGENTS.md`.**
- **B. A `REVIEW.md`,** which Claude Code's reviews read.
- **C. A review skill** in this setup.
- **D. Rules in `global-rules.md`.**

## Decision

Option A, with the heading "Code Review Rules": two points that are the same in every project, and
one with the mistakes that would hurt most in this project.

## Reasoning

- All three tools already load `AGENTS.md`. Checked in their documentation on 2026-12-24:
  [Codex](https://learn.chatgpt.com/docs/third-party/github.md) uses this heading for reviews on
  GitHub and recommends two or three rules,
  [Claude Code](https://code.claude.com/docs/en/code-review-customize.md) reads `CLAUDE.md` and
  `AGENTS.md` in reviews, and [Antigravity](https://antigravity.google/docs/rules.md) keeps
  `AGENTS.md` active all the time.
- Only Claude Code reads B, and a second file could drift from the first.
- C fails when a tool does not open the skill, and Claude Code already has `/code-review`.
- D would make a file longer that v1.9.0 made shorter, and it cannot name a project's own risks.

## Consequences

- `AGENTS.md` gets about 10 lines longer.
- Claude Code's `/code-review` may count a broken rule of `AGENTS.md` as a nit, and hide it unless
  it is started with `--include-nits`.
- `start-session` lists unresolved review comments through GitHub's GraphQL API, because the REST
  API does not say which are resolved. Claude Code's cloud sessions refuse GraphQL, so there it
  only says that it could not check.
- These are instructions, not a lock. All three tools followed them in one trial.
