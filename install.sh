#!/usr/bin/env bash
# Installs the multi-agent setup for Claude Code, OpenAI Codex, and Google Antigravity.
# Each tool gets the same global rules + the same skills, in the location it reads.
# Safe to re-run: your own rules are kept, and replaced files are backed up.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=lib/common.sh
. "$SRC/lib/common.sh"

usage() {
  cat <<'USAGE'
Usage: ./install.sh [--dry-run] [claude | codex | antigravity]

Installs the global rules and skills for every tool found on this machine,
or only for the tool you name.

Your own additions go in personal-rules.md (see personal-rules.example.md).

  --dry-run    show what would change, without changing anything
  -h, --help   show this help
USAGE
}

build_block() {  # Print the managed block: global rules, then personal rules if any.
  local rules
  rules="$(cat "$SRC/global-rules.md")" || return 1
  if [ -f "$SRC/personal-rules.md" ]; then
    rules="$rules"$'\n\n'"$(cat "$SRC/personal-rules.md")" || return 1
  fi
  printf '%s\n%s\n%s\n' "$MARK_BEGIN" "$rules" "$MARK_END"
}

install_rules() {  # $1 = target rules file
  local file="$1" own new
  new="$BLOCK"
  if [ -f "$file" ]; then
    check_markers "$file" || return 1
    own="$(strip_block "$file")" || return 1
    if [ -n "$own" ]; then new="$own"$'\n\n'"$new"; fi
    if [ "$new" = "$(cat "$file")" ]; then
      report "rules  -> $file (unchanged)"
      return 0
    fi
    backup_copy "$file" || return 1
  fi
  write_file "$file" "$new" || return 1
  report "rules  -> $file"
}

install_skills() {  # $1 = target skills dir
  local dest="$1" dir name target updated=0 unchanged=0 kept=0
  change mkdir -p "$dest" || return 1
  for dir in "$SRC"/skills/*/; do
    dir="${dir%/}"
    name="$(basename "$dir")"
    target="$dest/$name"
    if [ -e "$target" ] || [ -L "$target" ]; then
      if diff -r -x .DS_Store "$dir" "$target" > /dev/null 2>&1; then
        unchanged=$((unchanged + 1))
        continue
      fi
      if ! is_our_skill "$target"; then
        kept=$((kept + 1))
        report "NOTE: kept your own skill $target"
        report "      Ours with that name was not installed. To get it, rename yours and run this again."
        continue
      fi
      backup_move "$target" || return 1
    fi
    change cp -R "$dir" "$target" || return 1
    updated=$((updated + 1))
  done
  if [ "$kept" = 0 ]; then
    report "skills -> $dest ($updated installed, $unchanged unchanged)"
  else
    report "skills -> $dest ($updated installed, $unchanged unchanged, $kept not installed)"
  fi
  remove_retired_skills "$dest"
}

install_guard() {  # $1 = tool, $2 = skills dir
  local file source
  case "$1" in
    codex) file="$CODEX_RULES" source="$SRC/guards/codex.rules" ;;
    antigravity) file="$ANTIGRAVITY_HOOKS" source="$SRC/guards/antigravity-hooks.json" ;;
    *) return 0 ;;
  esac
  if cmp -s "$source" "$file"; then
    report "guard  -> $file (unchanged)"
    return 0
  fi
  if [ "$1" = antigravity ]; then
    # The hook runs a script of our merge-work skill, so it needs that skill.
    if [ -e "$2/merge-work" ] && ! is_our_skill "$2/merge-work"; then return 0; fi
    # Other hooks may be in this file, and JSON cannot be merged safely in Bash.
    if [ -e "$file" ] || [ -L "$file" ]; then
      if grep -qF -- "$ANTIGRAVITY_GUARD" "$file" 2>/dev/null; then
        report "guard  -> $file (already there)"
      else
        report "NOTE: $file has other hooks and was not changed."
        report "      To add the guard, copy the entry from $source into it."
      fi
      return 0
    fi
  elif [ -e "$file" ]; then
    backup_copy "$file" || return 1
  fi
  change mkdir -p "$(dirname "$file")" || return 1
  write_file "$file" "$(cat "$source")" || return 1
  report "guard  -> $file"
}

parse_args "$@"

if [ -f "$SRC/personal-rules.md" ] && grep -qF -e "$MARK_BEGIN" -e "$MARK_END" "$SRC/personal-rules.md"; then
  echo "error: personal-rules.md must not contain the multi-agent-setup marker lines." >&2
  exit 1
fi
BLOCK="$(build_block)"

found=0
failed=0
for entry in "${TOOLS[@]}"; do
  IFS='|' read -r name home rules skills <<< "$entry"
  if [ -n "$ONLY" ] && [ "$ONLY" != "$name" ]; then continue; fi
  if [ ! -d "$home" ]; then
    echo "[$name] not found ($home missing) - skipped. Run the tool once, then re-run this script."
    continue
  fi
  echo "[$name]"
  found=1
  install_rules "$rules" || failed=1
  install_skills "$skills" || failed=1
  install_guard "$name" "$skills" || failed=1
done

echo
if [ -d "$BACKUP_DIR" ]; then echo "Backups of replaced files: $BACKUP_DIR"; fi
if [ "$failed" = 1 ]; then
  echo "Finished with errors, see above." >&2
  exit 1
elif [ "$DRY_RUN" = 1 ]; then
  echo "Dry run: nothing was changed."
elif [ "$found" = 1 ]; then
  echo "Done. Restart each tool (new session) to load the changes."
else
  echo "Nothing installed."
fi
