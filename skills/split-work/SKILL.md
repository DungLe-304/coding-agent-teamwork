---
name: split-work
description: Split work into 2 or 3 independent tasks for agents that work at the same time - one git worktree, branch, and handoff per task. Run it when you want to work in parallel.
disable-model-invocation: true
---

# Split work into parallel tasks

This skill prepares the folders. The user opens them: never launch an agent, and never
run anything in the background.

1. **Check.** If one of these fails, say what to fix and stop:
   - This is a git repo with an AGENTS.md and at least one commit.
   - A branch is checked out (`git branch --show-current` prints a name). It is the
     base branch.
   - There are no uncommitted changes. This prints nothing (it leaves out untracked
     `.DS_Store` files, which step 3 handles):

```bash
git status --porcelain -uall | sed '/^?? "\{0,1\}\(.*\/\)\{0,1\}\.DS_Store"\{0,1\}$/d'
```

   - This is not a task worktree: there is no `docs/handoffs/<branch>.md` for the current
     branch, with each `/` in the branch name written as `-`.
   - `git check-ignore docs/handoffs/task-x.md` prints nothing. The task handoffs must be
     committed.

   If `git config extensions.worktreeConfig` prints `true`, warn that Antigravity may
   stop responding in worktrees. Never set that option.
2. **Propose 2 tasks,** or 3 at most. For each: a short name in kebab-case, the goal,
   the files it may edit, how to tell that it is done (the tests, and what to see work if
   AGENTS.md has a Verify section), and which tool suits it if the user named any.
   - Two tasks must not edit the same file.
   - If one task needs another's result, it is not parallel. Leave it for after the
     merge.
   - If the work does not split cleanly, say so and recommend doing it in sequence.
3. **Show** the proposal, the branches, and the full worktree paths. On macOS, if
   `git check-ignore .DS_Store` prints nothing, also offer to add `.DS_Store` to
   `.git/info/exclude`: Finder creates these files, and they would stop `merge-work`.
   All worktrees of the repo share this setting, and it is not committed. Never delete
   the file. Wait for approval. Only if the user approves the `.DS_Store` part, run:

```bash
printf '\n.DS_Store\n' >> "$(git rev-parse --git-path info/exclude)"
```

4. **Create the branch and worktree** of each task from the base branch. Run this from
   the root of the repo, whose folder name is `<repo>`. Keep the quotes: paths may
   contain spaces.

```bash
git worktree add -b "task/<name>" "../<repo>-worktrees/<name>" "<base>"
```

   If the branch, the folder, or the handoff file already exists, stop and ask. Never
   reuse or overwrite one.
5. **Create the task handoff** in the worktree: `docs/handoffs/task-<name>.md`, from
   `docs/_handoff-template.md`. If the project has none, use
   `../project-setup/templates/handoff.md`, relative to this skill's folder.
   - Frontmatter: fill in every field, with `status: ready` and `branch: task/<name>`, and
     add `base: <base branch>`. `last_agent` is your own name.
   - Before "Current objective", add `## Task` with **Goal**, **May edit**,
     **Must not edit**, and **Done when**.
   - At the end, add `## For the merge`, with "None."
   - Keep every other section, with "None." if there is nothing to say.

   Commit only this file, on the task branch. The user approved this commit in step 3,
   and the task only shows up as open with it.
6. **List ignored files** in the main checkout that the task may need, such as `.env` or
   installed dependencies: git does not copy them into a worktree. Do not copy any
   without asking. For dependencies, prefer the install command from AGENTS.md.
7. **Report** the full path of each worktree, and what the user does next, for each one:
   open each worktree in its own editor window, one at a time (two "open" commands in a
   row can put both in one window), check the folder name, accept the tool's trust prompt
   if it shows one, and type "start session". Say that the main checkout should stay
   untouched until the merge, and that `merge-work` brings the tasks back.
