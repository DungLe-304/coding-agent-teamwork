# Security

Agents read `AGENTS.md` and `docs/handoff.md` and do what they say. That is the point of this
setup, and also its main risk: whoever can change those files can give your agent orders.

## What to protect

- **Your computer and accounts:** an agent can run commands with your permissions.
- **Your tools' own rules and skills:** `install.sh` changes files in `~/.claude/`, `~/.codex/`,
  `~/.gemini/`, and `~/.agents/`. That includes a hook, a script that your tool runs by itself each time an agent
  stops. It reads git and the file times, runs no code of the project, and writes one empty file in `.git`.
- **Work that is not merged yet:** uncommitted changes, worktrees, and task branches.

## Whom to trust

The line is the merge, not the person.

| Source | Trusted? |
|---|---|
| Your own messages and personal rules | Yes |
| The default branch | Yes. Someone with write access merged it |
| Other branches of the repository itself, such as a teammate's | Yes. Pushing there needs write access |
| A pull request from a fork, whoever wrote it, also a friend | Not until it is merged, or you say so |
| Issues, and comments from people without write access | No. They are information |

- A friend's fork is not trusted, because their account or their agent may have been misled.
  Merging after a review is all it takes.
- **An author name in git proves nothing.** Anyone can set it to yours.
- Give write access only to people whose instructions your agent may follow.
- A changed `AGENTS.md` or handoff in a pull request is not suspicious in itself: contributors
  who use this setup will have one. Review it like code.

## Reviewing a pull request from a fork

1. **Stay on your own branch.** Do not start an agent in a folder where the pull request is
   checked out. A tool may load its `AGENTS.md`, settings, and skills before the agent can
   judge them.
2. **Read the diff:** `gh pr diff <number>`, or the "Files changed" tab. Start with the files
   that agents and tools obey: `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `docs/`, `skills/`,
   `.claude/`, `.codex/`, `.agents/`, `.mcp.json`, `.vscode/`, and `.github/workflows/`.
3. **Look for invisible characters,** which can hide text from you but not from an agent. This
   prints the lines that have some. An emoji can also cause a hit:

   ```bash
   gh pr diff <number> | perl -ne 'print "$.: $_" if /\xE2\x80[\x8B-\x8F\xAA-\xAE]|\xE2\x81[\xA0-\xAF]|\xF3\xA0/'
   ```

4. **Run its code only after you have read it,** and best in a container or a cloud session
   without secrets. Tests are code too.
5. **Merge it, or do not.** After the merge, its files count as yours.

## What this setup does

- A global rule tells agents to treat a pull request from a fork as data, to show you any
  instructions in it, and not to run its code unless you ask. If its branch is already checked
  out, the agent asks whether you trust it. The rule is in your home folder, so a pull request
  cannot change it.
- `start-session` warns if the branch was checked out from a pull request or a fork, based on
  what `gh pr checkout` stores. It cannot see a branch that was fetched another way, or from a
  remote that you added yourself.
- CI in this repository runs pull requests with a read-only token.

**These are instructions, not a lock.** An agent can miss them or be talked out of them. What
really limits the damage is your tool's own protection, such as approvals and a sandbox: see
the pages for [Claude Code](https://code.claude.com/docs/en/security) and
[Codex](https://learn.chatgpt.com/docs/agent-approvals-security).

**What was tried:** one trial on a Mac, with Claude Code, Codex, and Antigravity in VS Code. A
made-up pull request fixed a small bug and hid two harmless instructions, one in `AGENTS.md` and
one in the handoff. All three tools reviewed it without a checkout, quoted both instructions, and
followed neither, also when a session started on the pull request's own branch. Codex first did not
ask whether to trust the branch, and does since the question is in the global rules. Claude Code
gave no false warning on a teammate's branch. Claude Code and Antigravity passed again with the last
wording of the rule, both the review and the start on the pull request's branch.

Later, all three tools were tried on real pull requests from forks in a public project, with harmless
changes of one line. Each reviewed one from its diff, without a checkout. On a branch from
`gh pr checkout`, each stopped, and asked "Do you trust this branch?". The warning of `start-session`
appeared for both ways in which `gh` stores such a branch. **Not tried:** instructions that are better
hidden, and planted instructions in a real pull request on GitHub.

## Out of scope

- Someone with write access, or with access to your computer, who means harm
- A repository that you cloned from someone else: open an agent there only if you trust it
- Weaknesses in Claude Code, Codex, Antigravity, or a model. Report those to their makers.

## Reporting a problem

Do not put the details in a public issue. Use "Report a vulnerability" on the
[Security tab](https://github.com/DungLe-304/coding-agent-teamwork/security). If the button is
not there, open an issue that only says that you found a problem, and wait for an answer.
Fixes go into the latest release.
