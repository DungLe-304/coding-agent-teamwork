# shellcheck shell=bash
# Shared by install.sh and uninstall.sh. Must work on macOS bash 3.2 and Linux.

MARK_BEGIN="<!-- BEGIN multi-agent-setup -->"
MARK_END="<!-- END multi-agent-setup -->"

# shellcheck disable=SC2034  # used by the scripts that source this file
# tool | config home (must exist) | global rules file | global skills dir
TOOLS=(
  "claude|$HOME/.claude|$HOME/.claude/CLAUDE.md|$HOME/.claude/skills"
  "codex|$HOME/.codex|$HOME/.codex/AGENTS.md|$HOME/.agents/skills"
  "antigravity|$HOME/.gemini|$HOME/.gemini/AGENTS.md|$HOME/.gemini/config/skills"
)

# Old names of renamed skills.
RETIRED_SKILLS=()

# Guards against forced Git deletions. Claude Code has its own in the merge-work skill.
# shellcheck disable=SC2034  # used by the scripts that source this file
CODEX_RULES="$HOME/.codex/rules/coding-agent-teamwork.rules"
# shellcheck disable=SC2034  # used by the scripts that source this file
ANTIGRAVITY_HOOKS="$HOME/.gemini/config/hooks.json"
# shellcheck disable=SC2034  # used by the scripts that source this file
ANTIGRAVITY_GUARD='merge-work/guard.sh'  # In every hooks.json that has our entry.

# How a skill of ours is told apart from a user's skill with the same name.
SKILL_DESCRIPTIONS="$SRC/lib/skill-descriptions.txt"
if [ ! -r "$SKILL_DESCRIPTIONS" ]; then
  echo "error: $SKILL_DESCRIPTIONS is missing. Run this script from a complete copy of the repo." >&2
  exit 1
fi

# One backup dir per run, even when two runs start in the same second.
BACKUP_BASE="$HOME/.multi-agent-setup-backups/$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="$BACKUP_BASE"
n=1
while [ -e "$BACKUP_DIR" ]; do
  n=$((n + 1))
  BACKUP_DIR="$BACKUP_BASE-$n"
done
unset n

ONLY=""
DRY_RUN=0

parse_args() {  # Sets ONLY and DRY_RUN. Needs a usage() function in the calling script.
  while [ $# -gt 0 ]; do
    case "$1" in
      -h|--help) usage; exit 0 ;;
      --dry-run) DRY_RUN=1 ;;
      claude|codex|antigravity)
        if [ -n "$ONLY" ]; then
          echo "error: name one tool, or none for all of them" >&2
          exit 2
        fi
        ONLY="$1" ;;
      *)
        echo "error: unknown argument: $1" >&2
        usage >&2
        exit 2 ;;
    esac
    shift
  done
}

# Every change to the disk goes through the functions below, so --dry-run only
# has to be handled here.

change() {  # Run a command that modifies files, unless this is a dry run.
  if [ "$DRY_RUN" = 1 ]; then return 0; fi
  "$@"
}

write_file() {  # write_file <path> <content>
  # In place instead of mv, so a symlinked rules file stays a symlink.
  if [ "$DRY_RUN" = 1 ]; then return 0; fi
  printf '%s\n' "$2" > "$1"
}

report() {  # Print one line about a change.
  if [ "$DRY_RUN" = 1 ]; then echo "  (dry run) $*"; else echo "  $*"; fi
}

backup_path() {  # Backups mirror the layout of HOME.
  echo "$BACKUP_DIR/${1#"$HOME"/}"
}

backup_copy() {  # Copy a file into the backup dir.
  local dest
  dest="$(backup_path "$1")"
  change mkdir -p "$(dirname "$dest")" && change cp "$1" "$dest"
}

backup_move() {  # Move a skill out of the skills dir, so no tool loads duplicates.
  local dest
  dest="$(backup_path "$1")"
  change mkdir -p "$(dirname "$dest")" && change mv "$1" "$dest"
}

is_our_skill() {  # $1 = skill folder. True if its description is one of ours.
  # SKILL_DESCRIPTIONS also has the old ones, so copies from earlier versions count.
  local description
  description="$(sed -n 's/^description: *//p' "$1/SKILL.md" 2>/dev/null | head -n 1 | tr -d '\r')"
  [ -n "$description" ] && grep -qxF -- "$description" "$SKILL_DESCRIPTIONS"
}

remove_retired_skills() {  # $1 = target skills dir. Sets changed for uninstall.
  local name target
  # Bash 3.2 treats an empty array as unset under set -u.
  for name in ${RETIRED_SKILLS[@]+"${RETIRED_SKILLS[@]}"}; do
    target="$1/$name"
    if is_our_skill "$target"; then
      backup_move "$target" || return 1
      report "skills -> retired $target"
      # shellcheck disable=SC2034  # read by uninstall.sh
      changed=1
    fi
  done
}

markers_ok() {  # True if every BEGIN in the file has its END, in order.
  awk -v b="$MARK_BEGIN" -v e="$MARK_END" '
    { sub(/[ \t\r]+$/, "") }
    $0 == b { if (inside) bad = 1; inside = 1 }
    $0 == e { if (!inside) bad = 1; inside = 0 }
    END { exit (bad || inside) ? 1 : 0 }' "$1"
}

check_markers() {  # Refuse to touch a file whose block boundaries are unclear.
  if markers_ok "$1"; then return 0; fi
  {
    echo "  error: $1 was not changed."
    echo "         Its multi-agent-setup markers do not match up, so it is unclear which"
    echo "         lines are yours. Make sure there is one line of each, or neither:"
    echo "           $MARK_BEGIN"
    echo "           $MARK_END"
  } >&2
  return 1
}

strip_block() {  # Print the file without our block and without trailing blank lines.
  awk -v b="$MARK_BEGIN" -v e="$MARK_END" '
    { line = $0; sub(/[ \t\r]+$/, "", line) }
    line == b { skip = 1; next }
    line == e { skip = 0; next }
    skip { next }
    line == "" { blank = blank $0 "\n"; next }
    { printf "%s%s\n", blank, $0; blank = "" }' "$1"
}

has_block() {  # True if the file contains our block.
  awk -v b="$MARK_BEGIN" '
    { sub(/[ \t\r]+$/, "") }
    $0 == b { found = 1 }
    END { exit found ? 0 : 1 }' "$1"
}
