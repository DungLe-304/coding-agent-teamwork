---
date: 2026-12-23
status: accepted
---

# Support Windows through Git Bash

## Context
Windows users could only use the setup in WSL. Codex and Antigravity run commands in
PowerShell there, and the scripts and the commands in the skills are Bash.

## Options considered
- Rewrite the scripts and the skill commands in PowerShell.
- Small `.cmd` files that find Git Bash and run the existing scripts, and a global rule that
  tells agents to run the skill commands in Git Bash.

## Decision
Git Bash.

## Reasoning
- There is one set of scripts and commands to maintain and test.
- Every user has git, and Git for Windows includes Bash.
- `.cmd` files run from both PowerShell and CMD, and the PowerShell execution policy does
  not block them.

## Consequences
- `lib/git-bash.cmd` never starts a plain `bash`, because that may be WSL. It sets `HOME` to
  `USERPROFILE`, where the tools keep their settings.
- `.gitattributes` fixes the line endings, because Git for Windows checks files out with CRLF
  by default. In users' projects the handoffs can still have CRLF, so the skill commands
  remove it.
- The rule for the skill commands is an instruction that an agent can ignore. In the first
  trial both agents followed it, except that Codex used PowerShell for `split-work`, with
  the right result. The README still calls Windows support experimental.
