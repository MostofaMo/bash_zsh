# 103 — Text Reports & Pipelines

## What it is
Combining the classic text tools into **pipelines** that turn raw logs/data into
readable summaries: counts, top-N lists, and aligned columns.

## Why it matters
"Which IPs hit my server most? What are the top error messages?" — these are answered
in one line by chaining `grep | awk | sort | uniq -c | sort -nr | head`.

## Key concepts (in plain language)
- **The count idiom**: `... | sort | uniq -c | sort -nr` — frequency, most-common
  first.
- **Field extraction**: `cut -d, -f2` or `awk -F, '{print $2}'`.
- **`awk` for math/aggregation**: sums, averages, grouping with associative arrays.
- **`column -t`** — align ragged output into neat columns.
- **`paste`**, **`join`** — merge files side-by-side or on a key.
- **`tee`** — split a stream to a file *and* onward in the pipe.

## Examples
```bash
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -nr   # shells by popularity
awk -F, '{s[$1]+=$2} END{for(k in s) print k, s[k]}' sales.csv
... | column -t                                       # align columns
```

## Bash vs Zsh Differences
**Same in both** — every tool here (`awk`, `sort`, `uniq`, `cut`, `column`, `tee`) is
external. Process substitution `<(...)` works in both. The pipeline itself is
shell-agnostic.

