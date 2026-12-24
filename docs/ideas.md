# Ideas

- Try a handoff from a cloud session to Codex or Antigravity, and the setup script with another
  repo
- A script that runs real agents to test a changed skill. Each tool asks for permissions in
  its own way when nobody is there to answer, and each run uses up usage.
- A threat model in `docs/SECURITY.md`. Agents follow `AGENTS.md` and the handoff, so a pull
  request from a stranger could put instructions there.
- Let `maintenance` open a pull request when it runs on a schedule, instead of waiting for
  approval
- Try Claude Code on Windows, and a pull request with a squash merge there
- Try a handoff between the three tools in WSL. CI only runs the test suite there.
- Respect `CODEX_HOME` and similar variables
- Try the "Choose recommended skills" step of `project-setup` on a repo with a more
  specific stack, and check that it does not propose the same general workflow
  skills everywhere
- Try the helper rules where they are untested: Antigravity's Orchestrator mode (needs a
  plan that offers it), several helpers at the same time, and helpers in their own worktree
