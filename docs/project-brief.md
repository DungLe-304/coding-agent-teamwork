# Project brief

## Goal
Release v1.0 of coding-agent-teamwork (then called multi-agent-setup) as open source
(MIT): a small setup that lets Claude Code, OpenAI Codex, and Google Antigravity continue each other's
work on the same repository.

## Scope
- One set of global rules and seven skills, installed where each tool reads them
- Safe install, re-install, and uninstall on macOS and Linux
- Documentation and an example project

## Non-goals
- Windows support in v1.0
- Background agents, automatic permission bypass, or a daemon. This setup never starts
  an agent. It only says how helper agents behave if the user's tool starts them.
- Syncing anything beyond plain files in git

## Success criteria
- A new user can install it, hand off between two tools, and uninstall it
  without losing any of their own rules
- Tests and ShellCheck pass on macOS bash 3.2 and Linux
