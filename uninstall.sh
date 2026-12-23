#!/usr/bin/env bash
# Removes the multi-agent setup: our block in each rules file, and our skills.
# Your own rules and other skills are kept. Everything removed is backed up.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=lib/common.sh
. "$SRC/lib/common.sh"

usage() {
  cat <<'USAGE'
Usage: ./uninstall.sh [--dry-run] [claude | codex | antigravity]

Removes the global rules and skills from every tool, or only from the tool
you name. Project files (AGENTS.md, docs/) are never touched.

  --dry-run    show what would change, without changing anything
  -h, --help   show this help
USAGE
}

uninstall_rules() {  # $1 = rules file
  local file="$1" own
  if [ ! -f "$file" ]; then return 0; fi
  check_markers "$file" || return 1
  if ! has_block "$file"; then return 0; fi
  own="$(strip_block "$file")" || return 1
  backup_copy "$file" || return 1
  if [ -n "$own" ]; then
    write_file "$file" "$own" || return 1
    report "rules  -> removed our block from $file"
  elif [ -L "$file" ]; then
    write_file "$file" "" || return 1
    report "rules  -> emptied $file (kept the symlink)"
  else
    change rm "$file" || return 1
    report "rules  -> removed $file (nothing else was in it)"
  fi
  changed=1
}

uninstall_skills() {  # $1 = skills dir
  local dest="$1" dir target count=0
  for dir in "$SRC"/skills/*/; do
    target="$dest/$(basename "$dir")"
    if is_our_skill "$target"; then
      backup_move "$target" || return 1
      count=$((count + 1))
    elif [ -e "$target" ] || [ -L "$target" ]; then
      report "NOTE: kept your own skill $target"
    fi
  done
  if [ "$count" != 0 ]; then
    report "skills -> removed $count from $dest"
    changed=1
  fi
  remove_retired_skills "$dest"
}

uninstall_guard() {  # $1 = tool
  local file
  case "$1" in
    codex) file="$CODEX_RULES" ;;
    antigravity) file="$ANTIGRAVITY_HOOKS" ;;
    *) return 0 ;;
  esac
  if [ ! -e "$file" ]; then return 0; fi
  if [ "$1" = antigravity ] && ! cmp -s "$SRC/guards/antigravity-hooks.json" "$file"; then
    if grep -qF -- "$ANTIGRAVITY_GUARD" "$file"; then
      report "NOTE: $file has other content and was not changed."
      report "      Remove its \"coding-agent-teamwork\" entry yourself."
    fi
    return 0
  fi
  backup_move "$file" || return 1
  report "guard  -> removed $file"
  changed=1
}

parse_args "$@"
changed=0
failed=0
for entry in "${TOOLS[@]}"; do
  IFS='|' read -r name _ rules skills <<< "$entry"
  if [ -n "$ONLY" ] && [ "$ONLY" != "$name" ]; then continue; fi
  echo "[$name]"
  uninstall_rules "$rules" || failed=1
  uninstall_skills "$skills" || failed=1
  uninstall_guard "$name" || failed=1
done

echo
if [ -d "$BACKUP_DIR" ]; then echo "Backups of removed files: $BACKUP_DIR"; fi
if [ "$failed" = 1 ]; then
  echo "Finished with errors, see above." >&2
  exit 1
elif [ "$DRY_RUN" = 1 ]; then
  echo "Dry run: nothing was changed."
elif [ "$changed" = 1 ]; then
  echo "Done. Restart each tool (new session) to load the changes."
else
  echo "Nothing to remove."
fi
