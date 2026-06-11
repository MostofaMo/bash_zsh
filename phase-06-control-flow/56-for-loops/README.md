# 56 — for Loops

## What it is
A **`for`** loop repeats a block once for each item in a list. The list can be
words, files (globs), command output, or a numeric range.

## Why it matters
Batch operations — process every file, retry N times, iterate over a list —
are the bread and butter of automation, and `for` is the most natural way.

## Key concepts (in plain language)
- **List form:** `for x in a b c; do ...; done`.
- **Over files:** `for f in *.txt; do ...; done` (quote `"$f"` inside!).
- **Over a range:** `for i in {1..5}; do ...; done` or `seq`.
- **C-style:** `for (( i=0; i<5; i++ )); do ...; done`.
- **Over arguments:** `for arg in "$@"; do ...; done`.
- Quote the loop variable when using it: `"$f"`.

## Examples
```bash
for color in red green blue; do echo "$color"; done
for f in *.log; do echo "processing $f"; done
for i in {1..3}; do echo "attempt $i"; done
for (( i=10; i>0; i-- )); do echo "$i"; done   # countdown
for u in "$@"; do echo "arg: $u"; done
```

## Bash vs Zsh Differences
- **List, range, C-style for loops** — all work in both, same syntax.
- **Empty globs:** `for f in *.none` — in **Bash** the loop runs once with the
  literal `*.none` (unless `nullglob`); in **Zsh** it errors "no matches found"
  (unless `NULL_GLOB`). Guard with `nullglob`/`NULL_GLOB` or a check. (Same root
  cause as topic 14.)

