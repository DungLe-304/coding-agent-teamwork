# Trials

What was tried with real sessions in the three tools, and what was not. Most of these are single
runs on small projects, so read them as examples of what happened, not as proof that it always
works. The [devlogs](devlog/) have more. The trial of the rule about pull requests from forks is in
[Security](SECURITY.md#what-this-setup-does).

## A real handoff

One feature of this repo was passed through all three agents:

1. **Claude Code** wrote failing tests and committed them with a handoff
   ([72f1a34](https://github.com/DungLe-304/coding-agent-teamwork/commit/72f1a34)).
2. **Codex** implemented the feature and updated the handoff. It finished its
   turn, but did not wrap up or commit.
3. **Antigravity** saw that the handoff was still `in progress`, asked whether
   Codex was still working, re-ran the tests, wrapped up, and committed
   ([8ebe281](https://github.com/DungLe-304/coding-agent-teamwork/commit/8ebe281)).

The GIF in the [README](../README.md) shows selected frames, not the full sessions. Antigravity
calls the Codex session "interrupted", but Codex was not cut off mid-edit: its
code was complete and all tests passed.

A session that stops partway through a change was tested separately, once, on a small
Python repo. Claude Code had changed the test and one of two functions, so the program
crashed. The handoff still said `wrapped up`, because Claude Code had not updated it.
Antigravity found the unfinished change through git, asked before continuing, and
finished it without losing work. The stopping point was partly reconstructed: see the
[test log](devlog/2026-12-22.md).

Chat sync between Claude and Codex was on, so Codex may have had access to synced
Claude chats as well as the repo. That makes its step weaker evidence for the
handoff files than Antigravity's.

Other phrases were tried on a Mac: "where were we", "log this decision", and "hand off". With the rules
of v1.10.3, each of the three tools opened the right skill first, one run per phrase, although Codex had
left 142 skills out of its list, and finished the work. An agent started these sessions, without a chat
window, so Claude Code and Antigravity needed a second try with their tools allowed. After "hand off",
Antigravity left out of the daily log that the session before it had not wrapped up. The user also typed two
of the phrases in Codex, in VS Code and in a terminal, and both worked. **Not tried:** "log this decision"
and the new rules in a session that a user opens in Claude Code or Antigravity.

## The reminder before an agent stops

This was tried on December 30, on a Mac, with Claude Code 2.1.355, Codex CLI 0.180.0, and Antigravity CLI 1.6.5, on
copies of the demo project. An agent started the sessions, without a chat window. One run per case:

- **It comes once.** Each tool ran the hook, reminded the agent once, and then stopped. After a question that changed
  nothing, the hook stayed quiet. It also noticed a turn that only deleted a file.
- **Most of the time it was not needed.** After "start session", all three agents updated the handoff by themselves. To see
  the hook, the handoff was made to look older while the agent worked.
- **After the reminder,** Codex and Antigravity updated an old handoff in the first part. Claude Code did not, because the
  prompt asked for the code only. The text was then made clearer. In the second part, where the handoff was already
  complete, all three only corrected it.
- **The answer can get lost** without a chat window: in the first part, Codex ended with "Updated the handoff." only. With the
  new text, the last message of all three had the full answer. Antigravity printed it twice.
- **"wrap up"** left the old test results out of the handoff in all three tools, moved them to the devlog, and kept what was not
  verified.

- **Codex's own hook file** already had a hook of another tool, [RTK](https://github.com/rtk-ai/rtk), which shortens the output
  of commands. Ours was added next to it and approved with `/hooks`. The reminder then came once, and "start session" and
  "wrap up" worked.
- **RTK in all three tools:** 12 of the 14 Bash blocks tested went through unchanged. The other two, single commands in
  `merge-work` and `split-work`, gave the same result. RTK cuts a long `git diff` and says so.
- **Claude Code never forgot the handoff** in three sessions with six code changes, so nobody has seen it update one that it
  really forgot.

After the release of v1.11.0, Codex tried the reminder in a real chat window of Codex CLI 0.180.0, on a Mac. It came once, Codex
answered again, and the next turn was quiet. But an edit in the same second as the handoff was missed, because the
Bash of macOS compares whole seconds. After the fix in v1.11.1, Codex repeated the trial with an edit 32 ms after the
handoff: the reminder came once, with and without Codex's background process (`--no-daemon`).

**Not tried:** the chat windows of Claude Code, Antigravity, and the Codex desktop app, and Windows.

## Working in parallel

There were two trials with two tasks each, on small repos, on a Mac. One merged
locally, the other through pull requests, with one merge commit and one squash merge. In
both, Claude Code split and merged the work, and Codex and Antigravity did one task each.
The first cleanup after the squash merge deleted a branch that it should have kept, and no
work was lost. The rule was made clearer in v1.4.2, and a repeat of the cleanup kept the
branch. In a third trial, [on Windows](#windows-experimental), Codex split and merged the
work. In a fourth, on a Mac, Antigravity did.

More was tried on December 28, on a Mac, with v1.10.3. An agent started the sessions without a chat
window and answered in place of the user. One run each:

- **Three tasks at the same time.** Claude Code split the work, and then each tool did one task while the
  others were working. No task touched another one's files. Codex merged and cleaned up all three.
- **Tasks that conflict,** in each of the three tools. Two tasks changed the same lines but fit together: each tool
  kept both changes. A third contradicted one of them: each tool named the contradiction and asked, and
  left that task alone after the answer.
- **Tasks to keep,** in each of the three tools: one in progress, one with an uncommitted file, and one with a
  new commit after its squash merge. After "clean up all tasks", each tool removed only the
  finished one, and gave the user the commands for the one with the new commit.
- **`start-session`** in each of the three tools, with a merged task and a task whose folder was deleted. Each
  named both, and none changed or removed anything.

- **A merged result that is broken,** in each of the three tools, with two tasks that were fine on their own. In one
  pair, the tests of the merged result failed: each tool stopped that merge, went back to the last good
  state, and named the failing test. In the other pair, all tests passed but one program crashed: each tool
  found the crash when it ran the program, wrote it into the handoff, and did not clean up.
- **Pull requests on GitHub,** in each of the three tools, in a private repo, with one squash merge and one merge
  commit. No tool merged anything locally. After the merges on GitHub, each brought the handoffs together,
  ran the merged programs, removed the task with the merge commit, and kept the squash-merged one.

After a merge that was stopped because of a failing test, no tool wrote the failure into the main handoff.
With the text of v1.10.4, all three did, one run each. They were told to read the new skill from a file. After
the task was fixed, each merged it and removed that note again.

Antigravity could read the task folders only after they were added to its workspace. Codex ran with its
automatic review of approvals, which stopped a merge commit until the user approved the
changes to `AGENTS.md` and the handoffs by name.

Details are in the devlogs of [December 22](devlog/2026-12-22.md), [December 23](devlog/2026-12-23.md),
[December 24](devlog/2026-12-24.md), and [December 28](devlog/2026-12-28.md).

## Helper agents

Each of the three tools was the main agent once with its own subagent and
once with each of the other two tools as its helper. All nine combinations followed the rules,
on one small repo, on a Mac. **Not tried:** Orchestrator mode, several
helpers at the same time, and helpers in their own worktree. Whether one tool can call
another depends on the tools. This setup does not add that.

## Seeing a change work

Each part was tried once, on a Mac, on three small copies of the demo project.

- **A handoff through all three tools,** with a bug that the tests did not catch: `--month` did
  nothing. Claude Code named it as not verified, was told to leave it, and kept it on the list.
  Codex checked it first, and fixed the bug. The bug was easy to find, because Claude Code had
  already seen the cause in the code and wrote it in the handoff.
- **`project-setup`** in Codex, in a project whose README described the output wrongly. The
  section named what the program really prints. A script that posts to a chat channel was not
  run, and went under "Needs the user".
- **`docs/SECURITY.md`:** in a public project with a token and personal data, `project-setup` proposed the
  file in each of the three tools, and wrote it after the approval. In a small private project, Claude Code
  advised against one.
- **`maintenance`** in Claude Code, in a project from v1.6.0. It proposed the section, the rule,
  and the new handoff lines, and waited for approval.
- **`split-work` and `merge-work`** in Antigravity, with Claude Code and Codex on the two tasks.
  Claude Code used a subagent, and ran the checks again itself. Antigravity ran every check on
  the merged result before it offered the cleanup.

The "Verified" lines named what was run and what it showed. The same commands, run again on
code rebuilt from the diffs, gave the same output. Pull requests, and a merged result that does not work,
were tried [later](#working-in-parallel). **Not tried:** Windows, and a program that is not a command-line tool.

## Reviewing each other's work

This was tried once, on a Mac, on a copy of the demo project. A change passed all tests but
sent amounts through `float` and dropped bad rows without a message. Claude Code, Codex, and
Antigravity each found both problems, with file and line, and edited nothing. Codex then answered a
review with one real and one wrong finding: it fixed the first, rejected the second with the
reason, and wrote what stayed open into the handoff. The list of comments was tried on real pull
requests in each of the three tools: with open comments, `start-session` named them, and after all were resolved,
it said that there are none. After the release, `maintenance` and `project-setup` each added the section once in each of
the three tools, with points taken from the code, and wrote nothing before the approval. **Not tried:**
Windows, and the same review without the section, so the trial does not show how much the section
adds.

## Windows (experimental)

The test suite passes on Windows, and there was one trial with the Codex
and Antigravity apps, on a small repo on Windows 10. Codex set up the project, split the work,
and merged it. Antigravity took over from Codex, and each of them did one task. The cleanup
removed the merged task and kept the one with a later commit. Antigravity ran the commands of
`start-session` in Git Bash, and Codex the cleanup of `merge-work`. For `split-work`, Codex
used PowerShell and first needed permission to write to git's own files. `uninstall.cmd`
removed everything again. **Not tried:** Claude Code on Windows, pull requests, and squash
merges there.

## Claude Code in the cloud

The script was tried in one cloud environment, with this repo, and then in one full
handoff between two threads of a Claude Code project. The first ran `start-session`, made a
small change, ran `wrap-up`, and pushed its branch. The second was told only the name of the
branch. It ran `start-session`, and named the change, what was not verified, and the right next
step. In another trial, Codex on a Mac took over a branch from a cloud session, ran the check
that the handoff asked for, and handed it back. **Not tried:** the other skills in a cloud
session, a handoff from there to Antigravity, and a repo other than this one.
