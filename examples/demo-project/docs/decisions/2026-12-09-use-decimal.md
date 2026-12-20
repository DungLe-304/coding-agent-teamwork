---
date: 2026-12-09
status: accepted
---

# Use Decimal for amounts

## Context
A total was one cent off in a long file. The project brief says totals must
match the bank statement to the cent.

## Options considered
- Keep `float` and round after each addition. This hides the error but does not
  remove it.
- Store amounts as integer cents. Exact, but every input and output needs a
  conversion.
- `Decimal` from the standard library.

## Decision
Use `Decimal`, created directly from the CSV text.

## Reasoning
It is exact, needs no conversion code, and is in the standard library.

## Consequences
- Never create a `Decimal` from a `float`.
- `Decimal` is not JSON serializable, which matters for the planned `--json`.

Replaces [[2026-12-07-use-float]].
