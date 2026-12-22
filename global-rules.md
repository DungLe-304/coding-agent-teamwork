# Global working rules (all projects, all coding agents)

## Language
- Reply in the same language the user writes in.
- Write code, code comments, commit messages, and files under docs/ in
  the language the project already uses, whatever language we chat in.

## Multi-agent project memory
I work on the same projects with Claude Code, OpenAI Codex, and Google Antigravity.
Projects share context through `AGENTS.md` (rules) and a `docs/` folder that is
also an Obsidian vault (state, history, decisions).

### If the project already has AGENTS.md with a "Session protocol"
- Follow that protocol. It overrides the defaults below, except for milestones.
- Milestones, only if `docs/handoff.md` exists: after each finished step, and
  before each commit, briefly update it in place. Set `status: in progress` and refresh
  what is done, what is uncommitted, and the next steps. I may run out of usage
  at any moment, so do not wait for "wrap up". This applies even if the project
  has an older protocol that does not mention milestones.
- Pushing, merging, tagging, and releasing are not milestones. Never write push,
  pull request, CI, tag, or release status into `docs/handoff.md`. If a failure
  needs a fix, list the fix as a next step, naming the failing test or file. If a
  next step depends on a push or release, add a check, such as "Release v1.2, unless
  `git tag` already lists it". This also applies to older protocols.
- Parallel tasks: if `docs/handoffs/<branch>.md` exists for the current branch, with
  each `/` in the branch name written as `-`, use it instead of `docs/handoff.md`.
  Write the devlog to `docs/devlog/YYYY-MM-DD-<branch>.md`, and stay within the
  handoff's Task section. Do not edit `docs/handoff.md`, `CHANGELOG.md`, or
  `AGENTS.md`: put what they need under "For the merge" in the task handoff. This
  also applies to older protocols.
- At session start: read `docs/handoff.md`, run `git status`, and check whether
  the handoff is stale (the start-session skill has the commands). Also check
  `docs/.session/active` for another agent working in this folder, and ask me before
  editing anything if there is one. Then give me a 3-bullet summary of the current
  state before doing any work. The check for another agent also applies to older
  protocols.
- When I say "wrap up" (or invoke the wrap-up skill), follow the session-end steps.
  For a release, wrap up first and include the handoff in the release commit.

### If the project has no AGENTS.md
- In a git repository with real project code, mention once at the start that
  the multi-agent setup is missing and suggest the project-setup skill (`/project-setup` in Claude Code and Antigravity, `$project-setup` in Codex).
  Do not create the files unless I agree.
- For quick scripts, scratch folders, or one-off questions, say nothing.

### Hard rules
- Never write session state (progress, next steps, bugs) into AGENTS.md or
  CLAUDE.md. Session state goes in `docs/handoff.md` and `docs/devlog/`.
- Never create GEMINI.md. Antigravity reads AGENTS.md, and would load both files.
- Never edit files I mark as personal (e.g. `docs/personal-notes.md`).
- Only one agent edits a checkout at a time, also in projects with an older protocol.
  Agents working in parallel each have their own worktree and branch. Do not switch
  branches in a task worktree, and do not change another task's worktree unless I ask.
- If the handoff says another agent left work uncommitted, tell me before changing
  those files.
