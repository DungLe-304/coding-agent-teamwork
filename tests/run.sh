#!/usr/bin/env bash
# Test suite for install.sh and uninstall.sh. Plain bash, no dependencies.
#
# Every test runs in its own temporary HOME with its own copy of the repo, so
# neither your real tool config nor your personal-rules.md is ever used.
#
# Usage: tests/run.sh [name-filter]
set -u

REPO="$(cd "$(dirname "$0")/.." && pwd)"
REAL_HOME="$HOME"
FILTER="${1:-}"
BEGIN="<!-- BEGIN multi-agent-setup -->"
END="<!-- END multi-agent-setup -->"
SKILLS="log-decision maintenance project-setup start-session wrap-up"

WORK="$(mktemp -d "${TMPDIR:-/tmp}/multi-agent-setup-tests.XXXXXX")" || exit 1
WORK="$(cd "$WORK" && pwd -P)"
trap 'rm -rf "$WORK"' EXIT

# --- helpers ---------------------------------------------------------------

fail() { echo "ASSERT: $*"; exit 1; }

new_home() {  # new_home <tool-dir>...  Creates an isolated HOME and repo copy.
  HOME="$WORK/$TEST/home dir"
  RUN="$WORK/$TEST/repo copy"
  export HOME
  [ "$HOME" != "$REAL_HOME" ] || fail "refusing to run against the real HOME"
  mkdir -p "$HOME" "$RUN"
  local item
  for item in install.sh uninstall.sh lib skills global-rules.md personal-rules.example.md; do
    if [ -e "$REPO/$item" ]; then cp -R "$REPO/$item" "$RUN/$item"; fi
  done
  for item in "$@"; do mkdir -p "$HOME/$item"; done
}

all_tools() { new_home .claude .codex .gemini; }

install() { "$BASH" "$RUN/install.sh" "$@"; }
uninstall() { "$BASH" "$RUN/uninstall.sh" "$@"; }

snapshot() {  # Lists every path under a directory, with checksums and link targets.
  (
    cd "$1" || exit 1
    find . | LC_ALL=C sort
    find . -type f -exec cksum {} + | LC_ALL=C sort
    find . -type l -exec ls -l {} + | LC_ALL=C sort
  )
}

backups() { find "$HOME/.multi-agent-setup-backups" -type f 2>/dev/null; }

assert_has() { grep -qF -- "$2" "$1" || fail "$1 should contain: $2"; }
assert_lacks() { ! grep -qF -- "$2" "$1" || fail "$1 should not contain: $2"; }
assert_exists() { [ -e "$1" ] || fail "missing: $1"; }
assert_absent() { [ ! -e "$1" ] && [ ! -L "$1" ] || fail "should not exist: $1"; }
assert_eq() { [ "$1" = "$2" ] || fail "expected [$2], got [$1]"; }
assert_count() { assert_eq "$(grep -cF -- "$2" "$1")" "$3"; }
assert_fails() { if "$@"; then fail "should have failed: $*"; fi; }

assert_skills() {  # assert_skills <skills-dir>
  local s
  for s in $SKILLS; do assert_exists "$1/$s/SKILL.md"; done
}

# --- install ---------------------------------------------------------------

test_install_fresh_all_tools() {
  all_tools
  install
  local f
  for f in .claude/CLAUDE.md .codex/AGENTS.md .gemini/AGENTS.md; do
    assert_count "$HOME/$f" "$BEGIN" 1
    assert_count "$HOME/$f" "$END" 1
    assert_has "$HOME/$f" "Global working rules"
  done
  assert_skills "$HOME/.claude/skills"
  assert_skills "$HOME/.agents/skills"
  assert_skills "$HOME/.gemini/config/skills"
}

test_install_never_creates_gemini_md() {
  all_tools
  install
  assert_eq "$(find "$HOME" -name GEMINI.md)" ""
}

test_install_skips_missing_tool() {
  new_home .claude
  install
  assert_exists "$HOME/.claude/CLAUDE.md"
  assert_absent "$HOME/.codex"
  assert_absent "$HOME/.agents"
  assert_absent "$HOME/.gemini"
}

test_install_single_tool() {
  all_tools
  install codex
  assert_exists "$HOME/.codex/AGENTS.md"
  assert_absent "$HOME/.claude/CLAUDE.md"
  assert_absent "$HOME/.gemini/AGENTS.md"
}

test_install_keeps_and_backs_up_existing_rules() {
  new_home .claude
  printf 'my own rule' > "$HOME/.claude/CLAUDE.md"  # no trailing newline
  install
  assert_eq "$(head -n 1 "$HOME/.claude/CLAUDE.md")" "my own rule"
  assert_count "$HOME/.claude/CLAUDE.md" "$BEGIN" 1
  assert_eq "$(cat "$(backups)")" "my own rule"
}

test_install_keeps_rules_written_after_the_block() {
  new_home .claude
  install
  printf 'late rule\n' >> "$HOME/.claude/CLAUDE.md"
  install
  assert_count "$HOME/.claude/CLAUDE.md" "late rule" 1
  assert_count "$HOME/.claude/CLAUDE.md" "$BEGIN" 1
}

test_install_second_run_changes_nothing() {
  all_tools
  printf 'mine\n' > "$HOME/.claude/CLAUDE.md"
  install
  snapshot "$HOME" > "$WORK/$TEST/before"
  install
  snapshot "$HOME" > "$WORK/$TEST/after"
  diff "$WORK/$TEST/before" "$WORK/$TEST/after" || fail "second run changed files"
}

test_install_updates_do_not_pile_up_blank_lines() {
  new_home .claude
  printf 'mine\n' > "$HOME/.claude/CLAUDE.md"
  install
  local before i
  before="$(wc -l < "$HOME/.claude/CLAUDE.md")"
  for i in 1 2 3; do
    sed "s/^# Global working rules.*/# Global working rules v$i/" "$RUN/global-rules.md" > "$RUN/g"
    mv "$RUN/g" "$RUN/global-rules.md"
    install
  done
  assert_has "$HOME/.claude/CLAUDE.md" "# Global working rules v3"
  assert_eq "$(wc -l < "$HOME/.claude/CLAUDE.md")" "$before"
}

test_install_upgrades_v0_1_block() {
  new_home .claude
  printf 'mine\n\n\n\n%s\nold v0.1 rule\n%s\n' "$BEGIN" "$END" > "$HOME/.claude/CLAUDE.md"
  install
  assert_has "$HOME/.claude/CLAUDE.md" "mine"
  assert_lacks "$HOME/.claude/CLAUDE.md" "old v0.1 rule"
  assert_count "$HOME/.claude/CLAUDE.md" "$BEGIN" 1
  assert_eq "$(sed -n 3p "$HOME/.claude/CLAUDE.md")" "$BEGIN"
}

test_install_leaves_file_with_missing_end_marker_alone() {
  all_tools
  printf 'top\n%s\nold\nprecious\n' "$BEGIN" > "$HOME/.claude/CLAUDE.md"
  cp "$HOME/.claude/CLAUDE.md" "$WORK/$TEST/before"
  assert_fails install 2> "$WORK/$TEST/err"
  cmp "$HOME/.claude/CLAUDE.md" "$WORK/$TEST/before" || fail "file was changed"
  assert_has "$WORK/$TEST/err" "CLAUDE.md"
  assert_exists "$HOME/.codex/AGENTS.md"  # the other tools still get installed
}

test_install_leaves_file_with_missing_begin_marker_alone() {
  new_home .claude
  printf 'top\nold\n%s\nprecious\n' "$END" > "$HOME/.claude/CLAUDE.md"
  cp "$HOME/.claude/CLAUDE.md" "$WORK/$TEST/before"
  assert_fails install
  cmp "$HOME/.claude/CLAUDE.md" "$WORK/$TEST/before" || fail "file was changed"
}

test_install_writes_through_symlinked_rules_file() {
  new_home .claude dotfiles
  printf 'mine\n%s\nold\n%s\n' "$BEGIN" "$END" > "$HOME/dotfiles/CLAUDE.md"
  ln -s "$HOME/dotfiles/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
  install
  [ -L "$HOME/.claude/CLAUDE.md" ] || fail "symlink was replaced"
  assert_has "$HOME/dotfiles/CLAUDE.md" "Global working rules"
}

test_install_runs_in_same_second_keep_separate_backups() {
  new_home .claude bin
  printf '#!/bin/sh\necho 20260101-000000\n' > "$HOME/bin/date"
  chmod +x "$HOME/bin/date"
  PATH="$HOME/bin:$PATH"
  printf 'original\n' > "$HOME/.claude/CLAUDE.md"
  install
  printf 'changed\n' > "$HOME/.claude/CLAUDE.md"
  install
  assert_eq "$(backups | wc -l | tr -d ' ')" 2
  backups | while IFS= read -r f; do cat "$f"; done | LC_ALL=C sort > "$WORK/$TEST/all"
  assert_eq "$(tr '\n' ' ' < "$WORK/$TEST/all")" "changed original "
}

test_install_backs_up_changed_skill_outside_skills_dir() {
  new_home .claude
  mkdir -p "$HOME/.claude/skills/wrap-up" "$HOME/.claude/skills/other"
  echo "user version" > "$HOME/.claude/skills/wrap-up/SKILL.md"
  echo "unrelated" > "$HOME/.claude/skills/other/SKILL.md"
  install
  cmp "$HOME/.claude/skills/wrap-up/SKILL.md" "$RUN/skills/wrap-up/SKILL.md" || fail "not updated"
  assert_eq "$(cat "$HOME/.claude/skills/other/SKILL.md")" "unrelated"
  assert_eq "$(cat "$(backups)")" "user version"
  assert_eq "$(find "$HOME/.claude/skills" -mindepth 1 -maxdepth 1 | wc -l | tr -d ' ')" 6
}

test_install_rejects_unknown_argument() {
  all_tools
  snapshot "$HOME" > "$WORK/$TEST/before"
  assert_fails install cluade
  assert_fails install --nope
  assert_fails install claude codex
  snapshot "$HOME" > "$WORK/$TEST/after"
  cmp "$WORK/$TEST/before" "$WORK/$TEST/after" || fail "files were changed"
}

test_install_help_changes_nothing() {
  all_tools
  install --help > "$WORK/$TEST/out"
  assert_has "$WORK/$TEST/out" "Usage:"
  assert_absent "$HOME/.claude/CLAUDE.md"
}

test_install_copies_codex_metadata() {
  new_home .codex
  install
  local s
  for s in project-setup maintenance; do
    assert_has "$HOME/.agents/skills/$s/agents/openai.yaml" "allow_implicit_invocation: false"
  done
}

# --- skills ----------------------------------------------------------------

test_skills_have_the_same_invocation_policy_in_claude_and_codex() {
  local s claude codex
  for s in $SKILLS; do
    claude=auto
    codex=auto
    if grep -qx 'disable-model-invocation: true' "$REPO/skills/$s/SKILL.md"; then claude=manual; fi
    if grep -qx '  allow_implicit_invocation: false' "$REPO/skills/$s/agents/openai.yaml" 2>/dev/null; then codex=manual; fi
    [ "$claude" = "$codex" ] || fail "$s is $claude in Claude Code (SKILL.md) but $codex in Codex (agents/openai.yaml)"
  done
}

test_handoff_template_is_installed_for_every_tool() {
  all_tools
  install
  local d
  for d in .claude/skills .agents/skills .gemini/config/skills; do
    assert_exists "$HOME/$d/project-setup/templates/handoff.md"
  done
}

test_handoff_template_copies_match_the_source() {
  local f
  for f in docs examples/demo-project/docs; do
    cmp "$REPO/skills/project-setup/templates/handoff.md" "$REPO/$f/_handoff-template.md" \
      || fail "$f/_handoff-template.md differs from the template in project-setup"
  done
}

test_handoffs_have_every_section_of_the_template() {
  local f section
  for f in docs examples/demo-project/docs; do
    grep '^## ' "$REPO/skills/project-setup/templates/handoff.md" > "$WORK/$TEST/sections"
    while IFS= read -r section; do
      grep -qxF -- "$section" "$REPO/$f/handoff.md" || fail "$f/handoff.md has no section: $section"
    done < "$WORK/$TEST/sections"
  done
}

test_handoffs_have_every_frontmatter_field_of_the_template() {
  local f field
  for f in docs examples/demo-project/docs; do
    sed -n '2,/^---$/s/^\([a-z_]*\):.*/\1/p' "$REPO/skills/project-setup/templates/handoff.md" > "$WORK/$TEST/fields"
    assert_has "$WORK/$TEST/fields" "status"
    while IFS= read -r field; do
      grep -q "^$field: ." "$REPO/$f/handoff.md" || fail "$f/handoff.md has no value for: $field"
    done < "$WORK/$TEST/fields"
  done
}

test_session_protocol_is_the_same_everywhere() {
  local f
  sed -n '/^## Session protocol/,/^```/p' "$REPO/skills/project-setup/SKILL.md" | sed '$d' > "$WORK/$TEST/source"
  assert_has "$WORK/$TEST/source" "status: in progress"
  for f in AGENTS.md examples/demo-project/AGENTS.md; do
    sed -n '/^## Session protocol/,$p' "$REPO/$f" | diff "$WORK/$TEST/source" - \
      || fail "the Session protocol in $f differs from the one in project-setup"
  done
}

test_global_rules_include_the_milestone_rule() {
  new_home .claude
  install
  assert_has "$HOME/.claude/CLAUDE.md" "status: in progress"
}

test_wrap_up_describes_the_state_after_the_commit() {
  local f
  for f in skills/wrap-up/SKILL.md skills/project-setup/SKILL.md; do
    tr -s ' \n' ' ' < "$REPO/$f" > "$WORK/$TEST/text"  # ignore line breaks
    assert_has "$WORK/$TEST/text" "as it will be after the suggested commit"
  done
}

test_handoff_leaves_out_what_git_and_github_know() {
  local f
  for f in global-rules.md skills/project-setup/SKILL.md skills/wrap-up/SKILL.md; do
    tr -s ' \n' ' ' < "$REPO/$f" > "$WORK/$TEST/text"  # ignore line breaks
    assert_has "$WORK/$TEST/text" "push, pull request, CI, tag, or release status"
    assert_has "$WORK/$TEST/text" "naming the failing test or file"
    # shellcheck disable=SC2016  # literal backticks
    assert_has "$WORK/$TEST/text" 'unless `git tag` already lists it'
    assert_has "$WORK/$TEST/text" "in the release commit"
  done
  for f in global-rules.md skills/project-setup/SKILL.md; do
    tr -s ' \n' ' ' < "$REPO/$f" > "$WORK/$TEST/text"
    assert_has "$WORK/$TEST/text" "Pushing, merging, tagging, and releasing are not milestones"
  done
  assert_has "$REPO/skills/project-setup/templates/handoff.md" "CI, tag, or release status"
}

test_project_setup_proposes_skills_before_writing_agents_md() {
  local skill="$REPO/skills/project-setup/SKILL.md" choose write
  choose="$(grep -n '^## Step [0-9]* — Choose recommended skills$' "$skill" | cut -d: -f1)"
  write="$(grep -n '^## Step [0-9]* — Create AGENTS.md' "$skill" | cut -d: -f1)"
  [ -n "$choose" ] || fail "project-setup has no step that chooses skills"
  [ "$choose" -lt "$write" ] || fail "project-setup chooses skills after writing AGENTS.md"
  sed -n "$choose,${write}p" "$skill" | tr -s ' \n' ' ' > "$WORK/$TEST/step"  # ignore line breaks
  assert_has "$WORK/$TEST/step" "wait for my approval"
  assert_has "$WORK/$TEST/step" "Never install anything"
  assert_has "$WORK/$TEST/step" "## Recommended skills"
  assert_has "$WORK/$TEST/step" "tell the user once, then work without it"
  assert_has "$WORK/$TEST/step" "leave the section out"
  assert_has "$WORK/$TEST/step" "Keep the prefix if two installed skills share the name"
}

test_maintenance_points_to_the_skill_step_in_project_setup() {
  tr -s ' \n' ' ' < "$REPO/skills/maintenance/SKILL.md" > "$WORK/$TEST/text"
  # shellcheck disable=SC2016  # literal backticks
  assert_has "$WORK/$TEST/text" '"Choose recommended skills" in `../project-setup/SKILL.md`'
  assert_has "$WORK/$TEST/text" "has no such section, offer to add one"
  assert_has "$WORK/$TEST/text" "Do not propose removing a skill only because this tool does not have it"
  assert_lacks "$WORK/$TEST/text" "work without it"  # the rule is not copied
}

test_personal_notes_are_ignored_before_they_are_created() {
  local skill="$REPO/skills/project-setup/SKILL.md" ignore create
  ignore="$(grep -nx 'docs/personal-notes.md' "$skill" | cut -d: -f1)"
  # shellcheck disable=SC2016  # literal backticks
  create="$(grep -n '^- `docs/personal-notes.md`' "$skill" | cut -d: -f1)"
  [ -n "$ignore" ] || fail "project-setup does not add docs/personal-notes.md to .gitignore"
  [ "$ignore" -lt "$create" ] || fail "project-setup ignores the file after creating it"
}

test_demo_project_does_not_contain_personal_notes() {
  assert_absent "$REPO/examples/demo-project/docs/personal-notes.md"
  grep -qx 'docs/personal-notes.md' "$REPO/examples/demo-project/.gitignore" || fail "not ignored in the demo"
}

# --- stale handoff check ---------------------------------------------------
# These run the commands exactly as written in the start-session skill.

skill_block() {  # skill_block <n>  Prints the nth bash block of start-session.
  awk -v n="$1" '
    /^```bash$/ { i++; inside = 1; next }
    /^```$/ { inside = 0 }
    inside && i == n' "$REPO/skills/start-session/SKILL.md"
}

new_project() {  # A git repo with one commit, on branch main.
  new_home
  export GIT_CONFIG_NOSYSTEM=1
  export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com
  export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com
  skill_block 1 > "$WORK/$TEST/check.sh"
  [ -s "$WORK/$TEST/check.sh" ] || fail "no bash block in start-session"
  mkdir -p "$HOME/project/docs"
  cd "$HOME/project"
  git init -q
  git symbolic-ref HEAD refs/heads/main
  commit_file start
}

commit_file() {  # commit_file <name>  Commits a new file, with the name as message.
  echo "$1" > "$1.txt"
  git add "$1.txt"
  git commit -qm "$1"
}

write_handoff() {  # write_handoff [status]  Like an agent would, at the current HEAD.
  printf -- '---\nstatus: %s\nbranch: %s\ncommit: %s\n---\n# Handoff\n' \
    "${1:-wrapped up}" "$(git branch --show-current)" "$(git rev-parse --short HEAD)" > docs/handoff.md
}

commit_handoff() { git add -f docs/handoff.md; git commit -qm "save handoff"; }

check() { "$BASH" "$WORK/$TEST/check.sh" > "$WORK/$TEST/out" 2>&1 || fail "check failed: $(cat "$WORK/$TEST/out")"; }
assert_warns() { assert_has "$WORK/$TEST/out" "WARNING"; assert_has "$WORK/$TEST/out" "$1"; }
assert_no_warning() { assert_lacks "$WORK/$TEST/out" "WARNING"; }

test_stale_check_is_quiet_after_a_normal_wrap_up() {
  new_project
  echo work > work.txt
  write_handoff
  git add -A
  git commit -qm "work and handoff"
  check
  assert_no_warning
  assert_lacks "$WORK/$TEST/out" "NOTE"
}

test_stale_check_is_quiet_when_work_and_handoff_are_separate_commits() {
  new_project
  write_handoff
  commit_file work
  commit_handoff
  check
  assert_no_warning
}

test_stale_check_lists_commits_after_the_handoff() {
  new_project
  write_handoff
  commit_handoff
  commit_file later-one
  commit_file later-two
  check
  assert_warns "later-one"
  assert_warns "later-two"
  assert_lacks "$WORK/$TEST/out" "save handoff"
}

test_stale_check_uses_stored_commit_when_handoff_has_uncommitted_changes() {
  new_project
  write_handoff
  commit_handoff
  commit_file covered
  write_handoff
  check
  assert_no_warning
  commit_file later
  check
  assert_warns "later"
  assert_lacks "$WORK/$TEST/out" "covered"
}

test_stale_check_uses_stored_commit_when_handoff_is_untracked() {
  new_project
  write_handoff
  check
  assert_no_warning
  commit_file later
  check
  assert_warns "later"
}

test_stale_check_uses_stored_commit_when_handoff_is_ignored() {
  new_project
  echo docs/ > .gitignore
  git add .gitignore
  git commit -qm ignore
  write_handoff
  check
  assert_no_warning
  commit_file later
  check
  assert_warns "later"
}

test_stale_check_uses_stored_commit_when_handoff_was_tracked_before() {
  new_project
  write_handoff
  commit_handoff
  git rm -q --cached docs/handoff.md
  echo docs/ > .gitignore
  git add .gitignore
  git commit -qm "stop tracking"
  commit_file covered
  write_handoff
  commit_file later
  check
  assert_warns "later"
  assert_lacks "$WORK/$TEST/out" "covered"
}

test_stale_check_reports_an_interrupted_session() {
  new_project
  write_handoff "in progress"
  commit_handoff
  check
  assert_warns "in progress"
}

test_stale_check_only_mentions_a_new_branch() {
  new_project
  write_handoff
  commit_handoff
  git checkout -q -b feature
  check
  assert_no_warning
  assert_has "$WORK/$TEST/out" "NOTE: the handoff was written on main, you are on feature"
}

test_stale_check_only_mentions_a_merged_branch() {
  new_project
  git checkout -q -b feature
  commit_file work
  write_handoff
  commit_handoff
  git checkout -q main
  git merge -q --no-ff --no-edit feature
  check
  assert_has "$WORK/$TEST/out" "NOTE: the handoff was written on feature, you are on main"
  assert_no_warning
}

test_stale_check_is_quiet_after_push_tag_and_merge_commit() {
  new_project
  git init -q --bare "$HOME/remote.git"
  git remote add origin "$HOME/remote.git"
  git push -q origin main
  git checkout -q -b feature
  commit_file one
  commit_file two
  write_handoff
  commit_handoff
  git push -q -u origin feature
  check
  assert_no_warning
  git checkout -q main
  git merge -q --no-ff --no-edit feature
  git tag v1
  git push -q origin main v1
  check
  assert_no_warning
  assert_eq "$(git status --porcelain)" ""  # nothing left to commit
}

test_stale_check_only_mentions_a_squash_merged_branch() {
  new_project
  git checkout -q -b feature
  commit_file one
  write_handoff
  commit_handoff
  commit_file two
  write_handoff
  commit_handoff
  git checkout -q main
  commit_file upstream
  git merge -q --squash feature
  git commit -qm "squashed feature"
  check
  assert_no_warning
  assert_has "$WORK/$TEST/out" "NOTE: the handoff came from feature"
  assert_has "$WORK/$TEST/out" "may not cover the last commits of that branch"
  # A fresh clone does not have the commits of the branch.
  git clone -q --no-local --single-branch --branch main . "$HOME/clone"
  cd "$HOME/clone"
  check
  assert_no_warning
  commit_file later
  check
  assert_warns "later"
}

test_stale_check_warns_about_rewritten_history() {
  new_project
  commit_file work
  write_handoff
  commit_handoff
  local old
  old="$(git rev-parse HEAD~1)"
  git checkout -q -b base HEAD~2
  commit_file upstream
  git checkout -q main
  git rebase -q base
  git cat-file -e "$old" || fail "the old commit should still exist locally"
  check
  assert_warns "rewritten"
}

test_stale_check_warns_about_rewritten_history_with_untracked_handoff() {
  new_project
  commit_file work
  write_handoff
  git commit -q --amend -m "amended work"
  check
  assert_warns "rewritten"
}

test_stale_check_warns_on_an_unrelated_branch() {
  new_project
  git branch other
  commit_file work
  write_handoff
  git checkout -q other
  check
  assert_warns "main"
}

test_stale_check_handles_old_handoffs_without_the_new_fields() {
  new_project
  printf -- '---\nupdated: 2026-01-01\n---\n' > docs/handoff.md
  check
  assert_no_warning
  commit_handoff
  commit_file later
  check
  assert_warns "later"
}

test_stale_check_handles_a_repo_without_commits() {
  new_project
  rm -rf .git
  git init -q
  printf -- '---\nstatus: wrapped up\nbranch: main\ncommit:\n---\n' > docs/handoff.md
  check
  assert_lacks "$WORK/$TEST/out" "fatal"
}

test_stale_check_ignores_a_commit_field_that_is_not_a_hash() {
  new_project
  printf -- '---\ncommit: --output=evil\n---\n' > docs/handoff.md
  check
  assert_eq "$(find . -name '*evil*')" ""
}

# --- live status -----------------------------------------------------------
# The second block of start-session: what the handoff leaves out.

live_status() {  # live_status [gh-script]  Runs it with only git, head, and maybe a fake gh.
  local bin="$WORK/$TEST/bin" tool
  rm -rf "$bin"
  mkdir -p "$bin"
  for tool in git head; do
    printf '#!/bin/sh\nexec "%s" "$@"\n' "$(command -v "$tool")" > "$bin/$tool"
  done
  if [ $# -gt 0 ]; then printf '#!/bin/sh\n%s\n' "$1" > "$bin/gh"; fi
  chmod +x "$bin"/*
  skill_block 2 > "$WORK/$TEST/live.sh"
  [ -s "$WORK/$TEST/live.sh" ] || fail "start-session has no live status block"
  PATH="$bin" "$BASH" "$WORK/$TEST/live.sh" > "$WORK/$TEST/out" 2>&1 || fail "failed: $(cat "$WORK/$TEST/out")"
}

test_live_status_works_without_gh() {
  new_project
  git tag v1
  live_status
  assert_has "$WORK/$TEST/out" "main"
  assert_has "$WORK/$TEST/out" "v1"
  assert_count "$WORK/$TEST/out" "PR and CI status skipped" 1
  assert_lacks "$WORK/$TEST/out" "not found"
}

test_live_status_works_when_gh_is_not_signed_in() {
  new_project
  live_status 'echo "run gh auth login" >&2; exit 4'
  assert_count "$WORK/$TEST/out" "PR and CI status skipped" 1
  assert_lacks "$WORK/$TEST/out" "auth login"
}

test_live_status_shows_pr_and_ci() {
  new_project
  # shellcheck disable=SC2016  # expanded by the fake gh
  live_status 'echo "fake $1 result"'
  assert_has "$WORK/$TEST/out" "fake pr result"
  assert_has "$WORK/$TEST/out" "fake run result"
  assert_lacks "$WORK/$TEST/out" "skipped"
}

# --- personal rules --------------------------------------------------------

test_personal_rules_are_added_inside_the_block() {
  all_tools
  printf 'Always greet me in Klingon.' > "$RUN/personal-rules.md"
  install
  local f
  for f in .claude/CLAUDE.md .codex/AGENTS.md .gemini/AGENTS.md; do
    assert_count "$HOME/$f" "Klingon" 1
    assert_count "$HOME/$f" "$END" 1
    assert_eq "$(tail -n 1 "$HOME/$f")" "$END"
  done
}

test_personal_rules_example_is_not_installed() {
  new_home .claude
  assert_exists "$RUN/personal-rules.example.md"
  install
  assert_lacks "$HOME/.claude/CLAUDE.md" "Vietnamese"
}

test_language_rule_is_neutral_unless_set_in_personal_rules() {
  new_home .claude
  install
  assert_lacks "$HOME/.claude/CLAUDE.md" "in English"
  assert_has "$HOME/.claude/CLAUDE.md" "the language the project already uses"
  cp "$RUN/personal-rules.example.md" "$RUN/personal-rules.md"
  install
  assert_has "$HOME/.claude/CLAUDE.md" "always in English"
  assert_has "$HOME/.claude/CLAUDE.md" "replaces the general language rule"
}

test_personal_rules_changes_are_picked_up() {
  new_home .claude
  echo "rule one" > "$RUN/personal-rules.md"
  install
  echo "rule two" > "$RUN/personal-rules.md"
  install
  assert_lacks "$HOME/.claude/CLAUDE.md" "rule one"
  assert_count "$HOME/.claude/CLAUDE.md" "rule two" 1
  rm "$RUN/personal-rules.md"
  install
  assert_lacks "$HOME/.claude/CLAUDE.md" "rule two"
}

test_personal_rules_containing_a_marker_are_rejected() {
  new_home .claude
  printf 'a\n%s\nb\n' "$END" > "$RUN/personal-rules.md"
  assert_fails install 2> "$WORK/$TEST/err"
  assert_has "$WORK/$TEST/err" "personal-rules.md"
  assert_absent "$HOME/.claude/CLAUDE.md"
}

# --- uninstall -------------------------------------------------------------

test_uninstall_restores_original_rules() {
  all_tools
  printf '# Mine\n\nrule one\n\nrule two\n' > "$HOME/.claude/CLAUDE.md"
  cp "$HOME/.claude/CLAUDE.md" "$WORK/$TEST/before"
  echo "personal" > "$RUN/personal-rules.md"
  install
  uninstall
  cmp "$HOME/.claude/CLAUDE.md" "$WORK/$TEST/before" || fail "rules differ from the original"
}

test_uninstall_removes_rules_files_that_only_held_the_block() {
  all_tools
  install
  uninstall
  assert_absent "$HOME/.claude/CLAUDE.md"
  assert_absent "$HOME/.codex/AGENTS.md"
  assert_absent "$HOME/.gemini/AGENTS.md"
}

test_uninstall_removes_only_our_skills() {
  all_tools
  install
  mkdir -p "$HOME/.claude/skills/other"
  echo "unrelated" > "$HOME/.claude/skills/other/SKILL.md"
  uninstall
  assert_eq "$(ls "$HOME/.claude/skills")" "other"
  assert_eq "$(ls "$HOME/.agents/skills")" ""
  assert_eq "$(ls "$HOME/.gemini/config/skills")" ""
}

test_uninstall_moves_skills_to_backup() {
  new_home .claude
  install
  echo "my edit" >> "$HOME/.claude/skills/wrap-up/SKILL.md"
  uninstall
  backups > "$WORK/$TEST/list"
  assert_has "$WORK/$TEST/list" ".claude/skills/wrap-up/SKILL.md"
  assert_has "$(grep wrap-up "$WORK/$TEST/list")" "my edit"
}

test_uninstall_single_tool() {
  all_tools
  install
  uninstall claude
  assert_absent "$HOME/.claude/CLAUDE.md"
  assert_exists "$HOME/.codex/AGENTS.md"
  assert_skills "$HOME/.agents/skills"
}

test_uninstall_without_install_changes_nothing() {
  all_tools
  printf 'mine\n\n\n' > "$HOME/.claude/CLAUDE.md"
  snapshot "$HOME" > "$WORK/$TEST/before"
  uninstall
  snapshot "$HOME" > "$WORK/$TEST/after"
  cmp "$WORK/$TEST/before" "$WORK/$TEST/after" || fail "files were changed"
}

test_uninstall_leaves_file_with_missing_end_marker_alone() {
  new_home .claude
  printf 'top\n%s\nold\nprecious\n' "$BEGIN" > "$HOME/.claude/CLAUDE.md"
  cp "$HOME/.claude/CLAUDE.md" "$WORK/$TEST/before"
  assert_fails uninstall 2> "$WORK/$TEST/err"
  cmp "$HOME/.claude/CLAUDE.md" "$WORK/$TEST/before" || fail "file was changed"
  assert_has "$WORK/$TEST/err" "markers"
}

test_uninstall_keeps_symlinked_rules_file() {
  new_home .claude dotfiles
  : > "$HOME/dotfiles/CLAUDE.md"
  ln -s "$HOME/dotfiles/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
  install
  uninstall
  [ -L "$HOME/.claude/CLAUDE.md" ] || fail "symlink was removed"
  assert_eq "$(cat "$HOME/dotfiles/CLAUDE.md")" ""
}

test_uninstall_rejects_unknown_argument() {
  all_tools
  install
  assert_fails uninstall cluade 2> "$WORK/$TEST/err"
  assert_has "$WORK/$TEST/err" "unknown argument"
  assert_exists "$HOME/.claude/CLAUDE.md"
}

# --- retired skills --------------------------------------------------------

rename_wrap_up() {  # Like a later release that renamed wrap-up to handoff.
  mv "$RUN/skills/wrap-up" "$RUN/skills/handoff"
  echo 'RETIRED_SKILLS=(wrap-up)' >> "$RUN/lib/common.sh"
}

test_install_moves_retired_skills_to_backup() {
  all_tools
  install
  rename_wrap_up
  install
  backups > "$WORK/$TEST/list" || true  # fails if there are none
  local d
  for d in .claude/skills .agents/skills .gemini/config/skills; do
    assert_absent "$HOME/$d/wrap-up"
    assert_exists "$HOME/$d/handoff/SKILL.md"
    assert_has "$WORK/$TEST/list" "$d/wrap-up/SKILL.md"
  done
}

test_uninstall_moves_retired_skills_to_backup() {
  all_tools
  install
  rename_wrap_up
  uninstall
  backups > "$WORK/$TEST/list"
  local d
  for d in .claude/skills .agents/skills .gemini/config/skills; do
    assert_absent "$HOME/$d/wrap-up"
    assert_has "$WORK/$TEST/list" "$d/wrap-up/SKILL.md"
  done
}

test_dry_run_install_reports_retired_skills() {
  all_tools
  install
  rename_wrap_up
  assert_dry_run_changes_nothing install
  assert_has "$WORK/$TEST/out" "wrap-up"
}

test_dry_run_uninstall_reports_retired_skills() {
  all_tools
  install
  rename_wrap_up
  assert_dry_run_changes_nothing uninstall
  assert_has "$WORK/$TEST/out" "wrap-up"
}

test_scripts_work_without_retired_skills() {
  # On bash 3.2, expanding an empty array under "set -u" is an error.
  all_tools
  echo 'RETIRED_SKILLS=()' >> "$RUN/lib/common.sh"
  install
  assert_skills "$HOME/.claude/skills"
  uninstall
  assert_eq "$(ls "$HOME/.claude/skills")" ""
}

test_retired_skills_are_not_current_skills() {
  new_home
  # shellcheck source=lib/common.sh
  . "$REPO/lib/common.sh"
  declare -p RETIRED_SKILLS > /dev/null 2>&1 || fail "lib/common.sh does not define RETIRED_SKILLS"
  local s
  for s in ${RETIRED_SKILLS[@]+"${RETIRED_SKILLS[@]}"}; do
    assert_absent "$REPO/skills/$s"
  done
}

# --- dry run ---------------------------------------------------------------

assert_dry_run_changes_nothing() {  # assert_dry_run_changes_nothing <command> [arg]...
  snapshot "$HOME" > "$WORK/$TEST/before"
  "$@" --dry-run > "$WORK/$TEST/out"
  snapshot "$HOME" > "$WORK/$TEST/after"
  diff "$WORK/$TEST/before" "$WORK/$TEST/after" || fail "dry run changed files"
  assert_has "$WORK/$TEST/out" "Dry run: nothing was changed."
}

test_dry_run_install_on_fresh_home() {
  all_tools
  assert_dry_run_changes_nothing install
  assert_has "$WORK/$TEST/out" ".claude/CLAUDE.md"
  assert_has "$WORK/$TEST/out" "5 installed"
}

test_dry_run_install_over_existing_files() {
  all_tools
  printf 'mine\n' > "$HOME/.claude/CLAUDE.md"
  mkdir -p "$HOME/.claude/skills/wrap-up"
  echo "user version" > "$HOME/.claude/skills/wrap-up/SKILL.md"
  assert_dry_run_changes_nothing install
  assert_dry_run_changes_nothing install claude
}

test_dry_run_uninstall() {
  all_tools
  printf 'mine\n' > "$HOME/.claude/CLAUDE.md"
  install
  assert_dry_run_changes_nothing uninstall
  assert_has "$WORK/$TEST/out" "removed 5 from"
  assert_dry_run_changes_nothing uninstall codex
}

test_dry_run_flag_works_before_the_tool_name() {
  all_tools
  install --dry-run claude > "$WORK/$TEST/out"
  assert_has "$WORK/$TEST/out" "[claude]"
  assert_lacks "$WORK/$TEST/out" "[codex]"
  assert_absent "$HOME/.claude/CLAUDE.md"
}

test_dry_run_reports_broken_markers() {
  new_home .claude
  printf '%s\nprecious\n' "$BEGIN" > "$HOME/.claude/CLAUDE.md"
  assert_fails install --dry-run 2> "$WORK/$TEST/err"
  assert_has "$WORK/$TEST/err" "markers"
}

# --- runner ----------------------------------------------------------------

fingerprint_real_home() {
  local f
  for f in .claude/CLAUDE.md .codex/AGENTS.md .gemini/AGENTS.md; do
    if [ -f "$REAL_HOME/$f" ]; then cksum "$REAL_HOME/$f"; fi
  done
  for f in .claude/skills .agents/skills .gemini/config/skills; do
    if [ -d "$REAL_HOME/$f" ]; then find "$REAL_HOME/$f" -name SKILL.md -exec cksum {} + | LC_ALL=C sort; fi
  done
  ls "$REAL_HOME/.multi-agent-setup-backups" 2>/dev/null
}

real_before="$(fingerprint_real_home)"
passed=0
failed=0
for TEST in $(declare -F | awk '{print $3}' | grep '^test_' | grep -F -- "$FILTER"); do
  mkdir -p "$WORK/$TEST"
  # Not inside an "if": that would switch off "set -e" in the test body.
  ( set -e; "$TEST" ) > "$WORK/$TEST/log" 2>&1
  status=$?
  if [ "$status" -eq 0 ]; then
    passed=$((passed + 1))
    echo "ok    $TEST"
  else
    failed=$((failed + 1))
    echo "FAIL  $TEST"
    sed 's/^/      /' "$WORK/$TEST/log"
  fi
done

echo
echo "$passed passed, $failed failed (bash $BASH_VERSION)"
if [ "$real_before" != "$(fingerprint_real_home)" ]; then
  echo "ERROR: files in the real HOME changed during the test run"
  exit 1
fi
[ "$failed" -eq 0 ] && [ "$passed" -gt 0 ]
