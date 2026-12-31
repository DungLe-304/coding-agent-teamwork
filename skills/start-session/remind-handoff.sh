#!/usr/bin/env bash
# Stop hook: reminds an agent once if it is about to stop, and files changed after the last
# update of the handoff. It never blocks work, and prints nothing outside of projects with a handoff.
#
# Usage: remind-handoff.sh claude | codex | antigravity   (the tool sends JSON on stdin)
# It writes one empty file, in the .git folder, so that the same changes cause one reminder only.
# Must run on macOS bash 3.2, on Linux, and in Git Bash.
LC_ALL=C
export LC_ALL

quiet() {  # Let the agent stop.
  if [ "$tool" = antigravity ]; then echo '{"decision":"stop"}'; fi
  exit 0
}

tool=$1
input=$(tr '\n' ' ')
has() { printf '%s\n' "$input" | grep -qE "\"$1\"[[:space:]]*:[[:space:]]*$2"; }

# Already continued by a hook, or not allowed to edit files.
if has '(stop_hook_active|continuationActive)' true || has permission_mode '"plan"'; then quiet; fi
# Antigravity also calls this after an error, after a cancel, and while tasks are running.
if [ "$tool" = antigravity ] && ! { has terminationReason '"NO_TOOL_CALL"' && has fullyIdle true; }; then quiet; fi

dir=$(printf '%s\n' "$input" |
  sed -nE 's/^([^"]|"[^"]*")*"cwd"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\2/p' |
  sed -e 's/\\u0026/\&/g' -e 's/\\\(.\)/\1/g')
if [ -d "$dir" ]; then cd "$dir" || quiet; fi
top=$(git rev-parse --show-toplevel 2>/dev/null) || quiet
cd "$top" 2>/dev/null || quiet

handoff=docs/handoffs/$(git branch --show-current | tr / -).md
[ -f "$handoff" ] || handoff=docs/handoff.md
[ -f "$handoff" ] || quiet
seen=$(git rev-parse --git-dir)/handoff-reminder  # touched by the last reminder

# Changes from before start-session wrote its marker belong to an earlier session.
is_new() {
  local old path=$1
  # A deleted file has no time, but deleting it changed the time of its folder.
  while ! [ -e "$path" ] && ! [ -L "$path" ]; do
    case "$path" in */*) path=${path%/*} ;; *) path=. ;; esac
  done
  for old in "$handoff" docs/.session/active "$seen"; do
    [ -e "$old" ] || continue
    [ "$path" -nt "$old" ] && continue
    # macOS Bash 3.2 compares whole seconds. Resolve ties with the system test,
    # which uses the file system's finer timestamps. Exact ties stay quiet.
    if [[ $OSTYPE == darwin* ]] && ! [ "$old" -nt "$path" ] &&
       /bin/test "$path" -nt "$old"; then continue; fi
    return 1
  done
  return 0
}

changed=
while IFS= read -r -d '' file; do
  case "$file" in docs/*) continue ;; esac  # the notes themselves
  if is_new "$file"; then changed=1; break; fi
done < <(git ls-files -z --modified --others --exclude-standard; git diff --cached --name-only -z)
[ -n "$changed" ] || quiet
: > "$seen" 2>/dev/null

decision=block
if [ "$tool" = antigravity ]; then decision='continue'; fi
# The branch name is left out: this text must be the same for every repo.
printf '{"decision":"%s","reason":"%s"}\n' "$decision" "Reminder from coding-agent-teamwork: \
files changed after the last update of the handoff (docs/handoff.md, or the one in docs/handoffs/ \
for a parallel task). If you finished a step, update the handoff now, as the milestone rule says. \
A task about code only does not rule that out. If you are in the middle of a step, the changes are \
not yours, the user told you not to edit the handoff, or you are a helper agent, change nothing. In every \
case, your next message replaces your last answer: end it with that answer again, complete."
