# 31 — awk (Field Processing)

## What it is
**`awk`** is a small programming language for processing text in **columns**. It
splits each line into fields and lets you print, compute, filter, and summarize
them. Think "spreadsheet logic from the command line."

## Why it matters
When data has columns (logs, CSVs, command output), awk is the most powerful
quick tool — picking columns, doing math, computing totals and averages, and
formatting reports, all in one expression.

## Key concepts (in plain language)
- **Fields:** `$1`, `$2`, … are columns; `$0` is the whole line; `NF` = number of
  fields; `NR` = current line number.
- **Structure:** `awk 'PATTERN { ACTION }'` — run ACTION on lines matching PATTERN.
- **Field separator:** `-F','` for CSV, `-F':'` for `/etc/passwd`.
- **Special blocks:** `BEGIN { }` runs first, `END { }` runs last (great for totals).
- Built-in math and variables, e.g. summing: `{ s += $2 } END { print s }`.

## Examples
```bash
awk '{ print $1 }' file              # first column
awk -F',' '{ print $1, $3 }' data.csv
awk '$3 > 100 { print $0 }' data     # filter rows
awk '{ sum += $2 } END { print sum }' nums
awk -F: '{ print $1 }' /etc/passwd   # usernames
awk 'NR==1 || /error/' log           # header + error lines
```

## Bash vs Zsh Differences
**Same in both** — `awk` (usually `gawk` or `mawk`) is an external program with
its own language, unaffected by which shell launched it.

