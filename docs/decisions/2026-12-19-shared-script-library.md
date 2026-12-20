---
date: 2026-12-19
status: accepted
---

# Shared library for install and uninstall

## Context
`uninstall.sh` needs the same tool paths, markers, argument parsing, and
backup logic as `install.sh`.

## Options considered
- Duplicate the code in both scripts. Each script stays a single file, but
  paths or markers could drift apart, and then uninstall would miss files.
- One script with subcommands. No drift, but it breaks the existing
  `./install.sh` usage.
- `lib/common.sh`, sourced by both scripts.

## Decision
Use `lib/common.sh`.

## Reasoning
Install and uninstall must agree exactly on what they manage, so that is
defined once. Users clone the repo anyway because the skills are separate files.

## Consequences
The scripts cannot be downloaded and run on their own (`curl | bash`).
