---
name: wrap-up
description: End a work session or hand off to another AI agent - update docs/handoff.md and today's devlog, then suggest a commit. Use when the user says "wrap up", "hand off", "switching to Codex/Antigravity", or is about to run out of usage.
---

# Wrap up / handoff

If you are a helper agent, do not wrap up: report to the main agent instead. The Session
protocol in AGENTS.md says who is a helper. If it does not, the global rules do.

Stop all new feature work. Wait for running helpers, or stop the ones you started, so
that nothing changes after the handoff is written. If you cannot wait for one or stop it,
name it and its task under "Blockers and known issues" in the handoff.

If `docs/handoffs/<branch>.md` exists for the current branch, with each `/` in the
branch name written as `-`, this is a parallel task. In the steps below, then:
- Overwrite that file instead of `docs/handoff.md`. Keep its `base` field, its Task
  section, and its "For the merge" section.
- Write the devlog to `docs/devlog/<YYYY-MM-DD>-<branch>.md`.
- Do not edit `docs/handoff.md`, `CHANGELOG.md`, or `AGENTS.md`. Put changelog lines and
  other changes to shared files under "For the merge".
- The suggested commit stays on the task branch.

Then:

1. Run `git status` and `git diff --stat`. Run the test/build command from
   AGENTS.md if it is quick; record the result.
   If AGENTS.md has a Verify section, also check the behavior that changed this session and
   that you have not seen work since its last change, if the check is quick and safe. Do
   not start fixing what you find: list it under Next steps.
2. **Overwrite** `docs/handoff.md` from `docs/_handoff-template.md`:
   - Keep every section, in order. Write "None." if there is nothing to say.
   - Fill in every frontmatter field. `last_agent` is your own name, and
     `status` is `wrapped up`. Only this skill and `merge-work` set that status.
   - Describe the repo as it will be after the suggested commit. Under
     Modified / uncommitted files, list only what that commit leaves out, with
     the reason, or write "None." Do not list the commit itself as a next step.
   - Under Test/build status, fill in `Tests`, `Verified`, and `Not verified`. If AGENTS.md
     has a Verify section, do this even if the project's template lacks these lines.
     `Verified` is only for what you ran and saw work yourself, after its last change, with
     what you saw. A test or a helper's report is not enough. List every other changed
     behavior under `Not verified`, with the reason. Copy the entries that the old handoff
     has there, unless you verified them. If you cannot verify something, wrap up anyway.
     Do not copy the old `Tests` and `Verified` entries, or other results of earlier sessions:
     the next agent reads the whole handoff every time. If the devlog does not have such a
     result, add it to your devlog entry in step 3. Keep known issues and open next steps.
   - Leave out push, pull request, CI, tag, or release status. If a failure needs a
     fix, list the fix under Next steps, naming the failing test or file. If a next
     step depends on a push or release, add a check, such as "Release v1.2, unless
     `git tag` already lists it".
   - Next steps must be specific enough that a different agent can continue with
     zero guesswork.
   - If the project has no `docs/_handoff-template.md`, copy it from
     `../project-setup/templates/handoff.md`, relative to this skill's folder.
3. Write `docs/devlog/<YYYY-MM-DD>.md` from `docs/devlog/_template.md`.
   If the file already exists, append a new section with the time and agent.
   If the session before yours was not wrapped up, include what it did, and name its agent:
   nobody else will write that down.
   Link any decisions with `[[wikilinks]]`.
4. If a design decision was made this session and not yet logged, create it in
   `docs/decisions/` from the template.
5. Do not touch AGENTS.md, CLAUDE.md, or docs/personal-notes.md.
6. Suggest a git commit message (e.g. `wip: <summary> (handoff)`). Do not commit
   unless the user asks. For a release, include these files in the release commit,
   so that tagging and pushing need no further update.
   If this session runs in the cloud (in Claude Code, `$CLAUDE_CODE_REMOTE` is `true`),
   work that is not pushed is lost with the machine, and the next agent cannot see it. Say
   so, and ask whether to commit and push the branch.
7. As the last step, empty the session marker. Do not delete it:

```bash
if [ -f docs/.session/active ]; then : > docs/.session/active; fi
```

8. Confirm in 2–3 lines what was saved.
