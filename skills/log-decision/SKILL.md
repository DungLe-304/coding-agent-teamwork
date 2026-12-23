---
name: log-decision
description: Record a design or technical decision in docs/decisions/ with alternatives and reasoning. Use when the user says "log this decision" or a significant choice was just made.
---

# Log a decision

If you are a helper agent, do not write the note: put the decision and its reasons in your
report to the main agent.

1. Create `docs/decisions/<YYYY-MM-DD>-<short-kebab-title>.md` from
   `docs/decisions/_template.md`.
2. Fill in: Context, Options considered (including the ones rejected and why),
   Decision, Reasoning, Consequences, `status: accepted`.
3. Use only reasoning the user or the conversation actually gave. If the "why"
   is unclear, ask the user — do not invent it.
4. If this replaces an older decision, set the old one to
   `status: superseded` and link both ways with `[[wikilinks]]`.
5. Add a link to today's devlog if it exists. For a parallel task, that is
   `docs/devlog/<YYYY-MM-DD>-<branch>.md`.
