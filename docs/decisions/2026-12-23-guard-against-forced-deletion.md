---
date: 2026-12-23
status: accepted
---

# Guard against forced Git deletions

## Context
In a trial, Claude Code deleted a squash-merged branch with `git branch -D`, although
`merge-work` told it to keep it. The rule was made clearer, but it was still only an
instruction. All three tools can now stop or question a command before it runs.

## Options considered
- **Instructions only.** Nothing to install, but nothing stops a mistake.
- **Deny rules in each tool's settings.** Claude Code and Antigravity keep them in a
  `settings.json` that the user edits as well. Bash cannot merge JSON safely, and a
  dependency such as `jq` is ruled out.
- **What each tool can load from a file of its own:** a hook in the frontmatter of
  `merge-work` for Claude Code, a rules file for Codex, and `hooks.json` for Antigravity.
- **A Codex hook** with the same script. It would match more spellings, but Codex skips a
  hook until the user has reviewed and trusted it, again after every change.

## Decision
The third option. Claude Code refuses the command, only after `merge-work` was started.
Codex and Antigravity ask, in every project. An existing Antigravity `hooks.json` is not
changed: the installer says which entry to add.

## Reasoning
- In Claude Code the hook belongs to the skill, so it can be strict: `merge-work` never
  forces a deletion. The other two are always active, where a forced deletion can be what
  the user wants, so they ask.
- `guard.sh` reads the command from the JSON with `sed` and `awk`, so it needs nothing else.

## Consequences
- It is a safety net, not a security boundary. A script can hide a command. Codex rules
  match the start of a command, so they miss `git -C <path> branch -D` and
  `git worktree remove <path> --force`.
- In Claude Code the guard stays on after `merge-work`, until the session ends or `/clear`.
- Codex rules are experimental. Codex reports an error if it cannot read a rules file, so a
  change in their format could need an update here.
- If the guard fails in Claude Code or Antigravity, the command goes through as before.

Related: [[2026-12-23-check-the-base-before-cleanup]]
