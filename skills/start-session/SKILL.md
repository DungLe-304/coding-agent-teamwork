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
4. Check whether the handoff is stale. Run this from the repo root:

```bash
f=docs/handoff.md
saved=$(sed -n 's/^commit: *"\{0,1\}\([0-9a-f]\{7,64\}\).*/\1/p' "$f" | head -n 1)
branch=$(sed -n 's/^branch: *//p' "$f" | head -n 1)
now=$(git branch --show-current)
if grep -q '^status: in progress' "$f"; then
  echo "WARNING: status is 'in progress': the last session was not wrapped up"
fi
# Last commit that saved the handoff, or the stored one if git has no current copy.
base=$saved
if git ls-files --error-unmatch "$f" >/dev/null 2>&1 && [ -z "$(git status --porcelain -- "$f")" ]; then
  base=$(git log -1 --format=%H -- "$f")
fi
if [ -n "$saved" ] && ! git merge-base --is-ancestor "$saved" HEAD 2>/dev/null; then
  echo "WARNING: $saved (on $branch) is not part of $now: history was rewritten, or this is another line of work"
  if [ "$base" = "$saved" ]; then base=; fi
elif [ -n "$branch" ] && [ "$branch" != "$now" ]; then
  echo "NOTE: the handoff was written on $branch, you are on $now"
fi
if [ -z "$base" ]; then
  echo "NOTE: no commit to compare with"
elif [ -n "$(git log --oneline --no-merges "$base..HEAD")" ]; then
  echo "WARNING: commits the handoff may not cover:"
  git log --oneline --no-merges "$base..HEAD"
fi
```

   - No output: the handoff is current.
   - NOTE: mention it, for example as a new or merged branch. It is not a problem.
   - WARNING: say so, then find out what really happened before you propose
     anything. Read the listed commits with `git show --stat`, and the
     uncommitted changes with `git diff`. Trust the code over the handoff.
   - If the status is `in progress`, first ask the user whether another agent is
     still working in this repo. If not, you are taking over an interrupted
     session: include its work in your own devlog entry when you wrap up.
5. Reply with exactly:
   - 3 bullets: where the project stands, what the last agent did, what is
     blocked. Include every WARNING.
   - The next step you propose (from the handoff's Next steps, corrected for
     what you found in step 4)
6. Wait for the user to confirm before starting work.
