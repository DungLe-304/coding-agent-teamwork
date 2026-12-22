# Ideas

- Windows support (PowerShell or Git Bash)
- Respect `CODEX_HOME` and similar variables
- Try the "Choose recommended skills" step of `project-setup` on a repo with a more
  specific stack, and check that it does not propose the same general workflow
  skills everywhere
- Before the v1.3 release: test parallel mode with two different tools on a small side
  repo, from `split-work` to the cleanup in `merge-work`
- If the v1.3 trial shows that it matters: new work in the worktree of a merged task shows
  as `merged` until it is committed, even if its handoff says `in progress`. Possible fix:
  in block 3 of `skills/start-session/SKILL.md`, show `merged` only if the handoff in the
  worktree matches the committed one
