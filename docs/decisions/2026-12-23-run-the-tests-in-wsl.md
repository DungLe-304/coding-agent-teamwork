---
date: 2026-12-23
status: accepted
---

# Run the tests in WSL 2 with the built-in installer

## Context
The README said that WSL should behave like Linux, but is untested. GitHub's Windows
runners support WSL 2, so CI can check it without a Windows computer.

## Options considered
- The `Vampire/setup-wsl` action. Shorter steps, but it is third-party code in our CI.
- `wsl --install`, which is already on the runner.

## Decision
Use `wsl --install --distribution Ubuntu`, and clone the repo inside WSL as a normal user.

## Reasoning
- It is the command Windows users run, and it adds no dependency.
- `Ubuntu` is the default distribution, so the job tests what most users get. Its version
  changes over time, as `ubuntu-latest` does.
- A checkout made by Git for Windows can get CRLF line endings, which break the scripts.

## Consequences
- The job installs Ubuntu on every run, so it can fail when that install does. The install
  hung once for 20 minutes, so the job stops it after 4 minutes and tries up to 3 times.
- It covers the scripts and the shell commands in the skills. It does not cover using
  Claude Code, Codex, or Antigravity in WSL, and the README says so.
- WSL 1 and other distributions are not tested.
