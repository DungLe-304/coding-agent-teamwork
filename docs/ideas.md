# Ideas

- Windows support (PowerShell or Git Bash)
- Respect `CODEX_HOME` and similar variables
- Test a session cut off mid-edit: stop an agent halfway through a change and see
  whether the next one recovers from the handoff and the diff
- Pushing or releasing after a wrap-up makes the handoff outdated and leads to
  another handoff commit. Describe the state after the push, or skip the update.
- Try the "Choose recommended skills" step of `project-setup` on a repo with a more
  specific stack, and check that it does not propose the same general workflow
  skills everywhere
