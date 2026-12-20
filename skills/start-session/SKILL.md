---
name: start-session
description: Start a work session in a multi-agent project - load AGENTS.md rules and docs/handoff.md, check git status, and summarize the current state. Use when the user says "start session", "where were we", or "continue".
---

# Start session

1. If the repo has no AGENTS.md, say so and suggest the project-setup skill. Stop.
2. Read `docs/handoff.md` (and `docs/project-brief.md` if this is your first
   time in this repo this session).
3. Run `git status` and `git log --oneline -5`. Compare with the handoff:
   flag any modified files the handoff does not mention.
4. Reply with exactly:
   - 3 bullets: where the project stands, what the last agent did, what is blocked
   - The next step you propose (from the handoff's Next steps)
5. Wait for the user to confirm before starting work.
