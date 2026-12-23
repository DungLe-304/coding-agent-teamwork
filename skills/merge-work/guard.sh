#!/bin/sh
# Hook that stops forced Git deletions before they run: `git branch -D`, `git worktree
# remove --force`, and `git update-ref -d`. A safety net for mistakes, not a security
# boundary: a script or an alias can hide these commands from it.
#
# Usage: guard.sh claude | antigravity   (the tool sends the call as JSON on stdin)
# - claude: refuses the command. Claude Code runs this only after merge-work was started.
# - antigravity: asks the user every time. Antigravity runs this for every command.
# Plain sh, sed, and awk, for macOS and Linux.
LC_ALL=C
export LC_ALL

input=$(tr '\n' ' ')
# The command is a JSON string. If it cannot be found, check the whole input.
command=$(printf '%s\n' "$input" |
  sed -nE 's/.*"(command|CommandLine)"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\2/p')
[ -n "$command" ] || command=$input

# Undo the JSON escapes that matter, drop quotes, and put each simple command on a line.
# A continued line (backslash, newline) becomes a space.
# shellcheck disable=SC2020  # one newline for each character
found=$(printf '%s\n' "$command" |
  sed -e 's/\\\\\\n/ /g' -e 's/\\[nr]/;/g' -e 's/\\t/ /g' -e 's/\\u0026/;/g' \
    -e 's/\\u003[ce]/ /g' -e 's/\\u0027//g' -e "s/[\\\\\"']//g" |
  tr ';&|(){}`' '\n\n\n\n\n\n\n\n' |
  awk '
    {
      for (i = 1; i <= NF; i++) if ($i == "git" || $i ~ /\/git$/) break
      # The first known word is the subcommand. Options of git come before it, such as
      # -C <path>, and without quotes a path with spaces is more than one word.
      sub_command = ""
      for (i++; i <= NF && sub_command == ""; i++)
        if ($i ~ /^(branch|worktree|update-ref|commit|push|log|show|grep)$/) sub_command = $i
      del = force = remove = 0
      for (; i <= NF && $i != "--"; i++) {
        if ($i == "remove") remove = 1
        if ($i == "--delete" || $i ~ /^-[a-zA-Z]*[dD]/) del = 1
        if ($i == "--force" || $i ~ /^-[a-zA-Z]*[fD]/) force = 1
      }
      if ((sub_command == "branch" && del && force) ||
          (sub_command == "worktree" && remove && force) ||
          (sub_command == "update-ref" && del)) { print "yes"; exit }
    }')

case "$1:$found" in
  claude:yes)
    echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"merge-work never forces the removal of a branch or worktree, even with the approval of the user. Keep it, report KEPT, and give the user the command to run themselves."}}' ;;
  antigravity:yes)
    echo '{"decision":"force_ask","reason":"This forces the removal of a branch or worktree and can delete unmerged work."}' ;;
  antigravity:*)
    echo '{}' ;;
esac
