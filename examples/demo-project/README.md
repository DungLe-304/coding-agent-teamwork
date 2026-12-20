# Demo project: expense-report

A made-up project that shows what `docs/` looks like after three sessions with
three different agents. The program is tiny but works; the sessions are
invented for illustration.

Read it in this order:

1. [AGENTS.md](AGENTS.md): the rules every agent reads. No progress notes here.
2. [docs/handoff.md](docs/handoff.md): where the last agent stopped. The next
   agent starts from this file.
3. [docs/devlog/](docs/devlog/): one file per day, with the agent's name.
4. [docs/decisions/](docs/decisions/): the first decision was replaced by the
   second, and each links to the other.

To see the links between notes, open `docs/` as a vault in Obsidian.

```bash
python3 report.py sample.csv
python3 -m unittest
```
