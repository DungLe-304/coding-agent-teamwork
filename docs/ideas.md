# Ideas

- Windows support (PowerShell or Git Bash)
- Respect `CODEX_HOME` and similar variables
- Try the "Choose recommended skills" step of `project-setup` on a repo with a more
  specific stack, and check that it does not propose the same general workflow
  skills everywhere
- If it turns out to matter: new work in the worktree of a merged task shows
  as `merged` until it is committed, even if its handoff says `in progress`. Possible fix:
  in block 3 of `skills/start-session/SKILL.md`, show `merged` only if the handoff in the
  worktree matches the committed one
