# 27 — cut, sort, uniq

## What it is
Three classic tools for slicing and tidying columnar/line data:
- **`cut`** — extract columns/fields from each line.
- **`sort`** — order lines (alphabetically, numerically, by field).
- **`uniq`** — collapse or count *adjacent* duplicate lines (so usually sort first).

## Why it matters
Logs, CSVs, and command output are tabular. These three turn raw text into tidy,
ordered, summarized results — the backbone of quick data wrangling.

## Key concepts (in plain language)
- **`cut -d',' -f1,3`** — split on commas, keep fields 1 and 3.
- **`cut -c1-10`** — keep characters 1–10.
- **`sort`** alpha; **`sort -n`** numeric; **`sort -r`** reverse;
  **`sort -k2`** by 2nd field; **`sort -t',' -k2 -n`** numeric by CSV col 2;
  **`sort -u`** sort + unique.
- **`uniq`** needs sorted input; **`uniq -c`** counts; **`uniq -d`** only dups.

## Examples
```bash
cut -d',' -f1 data.csv          # first CSV column
cut -d':' -f1 /etc/passwd       # usernames
sort names.txt                  # alphabetical
sort -n nums.txt                # numeric
sort data.txt | uniq -c | sort -rn   # frequency table
```

## Bash vs Zsh Differences
**Same in both** — all three are external programs, identical regardless of shell.

