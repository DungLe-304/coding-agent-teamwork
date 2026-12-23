---
date: 2026-12-22
status: accepted
---

# Rename the project to coding-agent-teamwork

## Context
The project started with handoffs. Since v1.3 and v1.4 it also covers parallel work and
helper agents. The name `multi-agent-setup` is generic and says little about any of these.

## Options considered
- `coding-agent-teamwork`: covers all three features. A GitHub search by name found no
  repository called this.
- `shared-repo-agents`: stresses the shared repo. No repository found either.
- Keep `multi-agent-setup`: no work, but the name stays vague.

## Decision
Use `coding-agent-teamwork`, chosen by the user. Keep the old name in the marker lines and
in `~/.multi-agent-setup-backups/`.

## Reasoning
The scripts find their own block by the marker lines. New markers would leave the old block
in place on every existing install. The backup folder already holds users' files, and one
folder is easier to find than two.

## Consequences
- The old name stays in the scripts, the tests, and the installed files, on purpose.
- GitHub redirects the old address, unless a new repository takes the old name.
- No migration code is needed.
