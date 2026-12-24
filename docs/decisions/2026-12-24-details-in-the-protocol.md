---
date: 2026-12-24
status: accepted
---

# Details in the Session protocol, the core in the global rules

## Context

`global-rules.md` grew from 260 words in v1.0 to 1,192 in v1.8, and `AGENTS.md` from 349 to 1,130.
Agents read both at every start, and both described milestones, the Verify rules, parallel tasks,
and helpers in full.

## Options considered

- **A. Only better wording,** with every detail in both files. A draft saved 7%.
- **B. The global rules only point to the protocol.** Shortest, but projects with an older
  protocol lose rules.
- **C. The core of each rule in the global rules, the details in the protocol.**
- **D. Move details to the skills.**

## Decision

Option C. Every safety rule stays in the global rules, and a test lists them.

## Reasoning

- The protocol must work alone, for someone who clones the repo without the global rules.
- D fails when a tool does not open the skill, as Codex did in the trial of v1.8.0.
- Every protocol since v1.0 has the 3-bullet summary, so the global rules no longer repeat it. The
  session end stays: without it, Codex left the handoff of a v1.0.1 project `in progress`.
- Two parts of the Verify rules became hard rules, because helpers follow only those.
- The rule about forks kept its exact wording, because a trial showed that all three tools follow it.

## Consequences

- With an older protocol, these details now come only from the skills: the name of a parallel
  task's devlog, and how to write a next step that depends on a failure or a release. `maintenance`
  adds them to the project.
- Together the two files are 9% shorter. Most of the rest is there because a trial needed it.
- Shorter rules may be followed differently. That needs a trial in real sessions.
