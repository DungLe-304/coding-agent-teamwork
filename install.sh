#!/usr/bin/env bash
# Installs the multi-agent setup for Claude Code, OpenAI Codex, and Google Antigravity.
# Each tool gets the same global rules + the same skills, in the location it reads.
# Safe to re-run: existing files are backed up, never silently overwritten.
#
# Usage: ./install.sh            # install for every tool found on this machine
#        ./install.sh claude     # only one tool (claude | codex | antigravity)
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
MARK_BEGIN="<!-- BEGIN multi-agent-setup -->"
MARK_END="<!-- END multi-agent-setup -->"
BACKUP_DIR="$HOME/.multi-agent-setup-backups/$STAMP"

# tool | config home (must exist) | global rules file | global skills dir
TOOLS=(
  "claude|$HOME/.claude|$HOME/.claude/CLAUDE.md|$HOME/.claude/skills"
  "codex|$HOME/.codex|$HOME/.codex/AGENTS.md|$HOME/.agents/skills"
  "antigravity|$HOME/.gemini|$HOME/.gemini/AGENTS.md|$HOME/.gemini/config/skills"
)

ONLY="${1:-}"

install_rules() {  # $1 = target rules file
  local file="$1"
  mkdir -p "$(dirname "$file")"
  if [ -f "$file" ]; then
    mkdir -p "$BACKUP_DIR"
    cp "$file" "$BACKUP_DIR/$(echo "$file" | sed "s|$HOME/||; s|/|_|g")"
    if grep -qF "$MARK_BEGIN" "$file"; then
      # Drop the previous copy of our block, keep everything else.
      awk -v b="$MARK_BEGIN" -v e="$MARK_END" '
        index($0,b){skip=1; next}
        index($0,e){skip=0; next}
        !skip' "$file" > "$file.tmp" && mv "$file.tmp" "$file"
    fi
    printf '\n' >> "$file"
    cat "$SRC/global-rules.md" >> "$file"
  else
    cp "$SRC/global-rules.md" "$file"
  fi
  echo "  rules  -> $file"
}

install_skills() {  # $1 = target skills dir
  local dest="$1"
  mkdir -p "$dest"
  for dir in "$SRC"/skills/*/; do
    local name target
    name="$(basename "$dir")"
    target="$dest/$name"
    if [ -d "$target" ]; then
      # Backups go outside the skills dir so no tool loads duplicates.
      mkdir -p "$BACKUP_DIR/skills-$(basename "$(dirname "$dest")")"
      mv "$target" "$BACKUP_DIR/skills-$(basename "$(dirname "$dest")")/$name"
    fi
    cp -R "$dir" "$target"
  done
  echo "  skills -> $dest ($(ls "$SRC/skills" | tr '\n' ' '))"
}

found=0
for entry in "${TOOLS[@]}"; do
  IFS='|' read -r name home rules skills <<< "$entry"
  if [ -n "$ONLY" ] && [ "$ONLY" != "$name" ]; then continue; fi
  if [ ! -d "$home" ]; then
    echo "[$name] not found ($home missing) - skipped. Run the tool once, then re-run this script."
    continue
  fi
  echo "[$name]"
  install_rules "$rules"
  install_skills "$skills"
  found=1
done

if [ -d "$BACKUP_DIR" ]; then echo; echo "Backups of replaced files: $BACKUP_DIR"; fi
if [ "$found" = 1 ]; then
  echo; echo "Done. Restart each tool (new session) to load the changes."
else
  echo; echo "Nothing installed."
fi
