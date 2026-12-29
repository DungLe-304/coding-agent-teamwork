---
name: merge-work
description: Merge finished parallel tasks back into their base branch, one at a time and with tests, fold their handoffs into docs/handoff.md, and clean up the worktrees. Run it when the tasks from split-work are wrapped up.
disable-model-invocation: true
---

# Merge parallel tasks

Run each Bash block below exactly as written, except for its `<placeholders>`. Do not shorten a
block, or replace it with your own commands: that drops checks. If you skip a block or change it,
say which one and why.

Run each block in a call of its own, with no other commands, and read its output before you go on.
A check that shares a call with the step after it cannot stop that step.

1. **Check the folder.** Run this in the checkout that has the base branch: the `base`
   field in the task handoffs. In a task worktree, name the right folder
   (`git worktree list` shows it) and stop. If there are uncommitted changes, stop as
   well. This lists them, without untracked `.DS_Store` files:

```bash
git status --porcelain -uall | sed '/^?? "\{0,1\}\(.*\/\)\{0,1\}\.DS_Store"\{0,1\}$/d'
```

   If it prints nothing but `git status --porcelain` does, `.DS_Store` is the only
   problem. Offer to add it to `.git/info/exclude`, which is not committed. If the user
   declines, stop. Never delete the file. Only after the user approves, run:

```bash
printf '\n.DS_Store\n' >> "$(git rev-parse --git-path info/exclude)"
```

2. **List the tasks** with the bash block in step 6 of `../start-session/SKILL.md`,
   relative to this skill's folder. Only merge a task that is `wrapped up` and has
   0 uncommitted files, not `unknown`. For the others, say what is missing and leave them. A task
   that is `merged` only needs step 6, if there is a NOTE for it, and step 7.
3. **Show what changed,** for each task to merge:
   - its changed files: `git diff --name-only "<base>...<branch>"`
   - the files that more than one task changed
   - the files outside "May edit" in its Task section. Its own handoff and devlog, and
     new notes in `docs/decisions/`, are fine.

   Propose an order and wait for approval.
4. **Pull requests.** If this project merges through pull requests, do not merge
   locally. Give the user the branches to open pull requests for, and stop. After those
   merges, and after the base branch is updated, continue at step 6 for each
   file that is left in `docs/handoffs/`.
5. **Merge one task.** Finish steps 5 and 6 for one task before the next. The block checks for
   uncommitted changes again, because some may be new since step 1:

```bash
if changes=$(git status --porcelain -uall) && [ -z "$changes" ]; then
  git merge --no-ff --no-commit "<branch>"
else
  echo "STOPPED: <branch> was not merged. Uncommitted changes, or git status failed:"
  printf '%s\n' "$changes"
  false
fi
```

   - On STOPPED, show the user the list and stop. Do not stash, commit, or delete these files
     to get past the check, and do not run `git merge` another way.
   - Resolve a conflict only if both intentions can be kept, and tell the user how. If
     not, ask.
   - If the task was merged before and continued, git reports a modify/delete conflict on
     its handoff. Read the branch's version (`git show "<branch>:docs/handoffs/<file>"`)
     for the fold, then remove the file with `git rm -f` as in step 6. After an earlier
     squash merge there may be more conflicts, so recommend a new task for new work once
     a task is merged.
   - Then run the tests from AGENTS.md. If they fail, run `git merge --abort`. After that,
     write into `docs/handoff.md`, under Next steps, which task was not merged and which test
     failed, with its error, and update the frontmatter. Commit only that file, on a branch if
     the base branch is protected. Name the failing test to the user, and stop. Do not fix the
     task on the base branch.
6. **Fold the task in:**
   - Apply the notes under "For the merge" in its handoff: changelog lines and so on.
   - Update `docs/handoff.md` for the merged state, with every frontmatter field.
     `status` is `wrapped up`, because the task was. Under Test/build status, keep what
     each task lists as `Not verified`. Remove a next step that says this task was not merged.
   - Remove the task handoff with `git rm -f "docs/handoffs/<file>"`. It needs `-f` because
     the merge is not committed yet. The file stays in the history of the task branch.
     The task's devlog stays where it is.
   - Commit, so that the merge and the fold are one commit.

   For a pull request that is already merged, the fold is its own commit, on a branch if
   the base branch is protected. Use `git rm` without `-f` there.
7. **Check the result and clean up.** After all merges, run the tests again. If AGENTS.md
   has a Verify section, also see the merged behavior work together once: each task was only
   checked on its own. Update Test/build status in `docs/handoff.md` with what you saw, and
   commit that, on a branch if the base branch is protected. If something does not work,
   tell the user, list it under Next steps, and stop before the cleanup.

   Then offer to remove the worktrees and branches of the merged tasks. For each worktree,
   first list the ignored files that would be lost, such as `.env`. Leave out `docs/.session/`.

```bash
git -C "<path>" status --porcelain --ignored
```

   After the user approves, run this whole block for each task, with `<base>` from its
   handoff. If the task has no worktree, leave out the `symbolic-ref` check and
   `git worktree remove`. The checks come first because `git branch -d` may compare with
   the pushed branch instead of the base, and because a worktree that is no longer on its
   branch can hold commits that are in no branch:

```bash
if git merge-base --is-ancestor "refs/heads/<branch>" "refs/heads/<base>" &&
  [ "$(git -C "<path>" symbolic-ref -q HEAD)" = "refs/heads/<branch>" ]; then
  git worktree remove "<path>" && git branch -d "<branch>"
else
  echo "KEPT <branch>: could not confirm that all its work is in <base>"
fi
```

   The user's approval covers only what this block removes. An answer such as "clean up all
   tasks" is not a reason to delete a KEPT task another way: run the block for it, and
   report KEPT. Never run `git worktree remove --force` or `git branch -D` yourself, even if
   you compared the files and they match. If the user wants a KEPT task gone, give them the
   commands to run, and say that `-D` skips git's check.

   If git refuses, tell the user why. On KEPT, leave both the worktree and the branch, and
   show the commits that are not in the base:
   `git log --oneline "<base>..<branch>"`, and `git -C "<path>" log --oneline "<base>..HEAD"`
   if the worktree is not on its branch. After a squash merge KEPT is expected, because git
   cannot see that the branch was merged: say so, and leave the cleanup to the user.
