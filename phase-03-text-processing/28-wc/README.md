# 28 — wc (Counting)

## What it is
**`wc`** = "word count". It counts **lines (`-l`)**, **words (`-w`)**, and
**characters/bytes (`-c`/`-m`)** in text. Tiny but constantly useful, especially
at the end of a pipe.

## Why it matters
"How many files?", "how many matches?", "how many lines in this log?" — all
answered by piping into `wc -l`. It turns streams into numbers.

## Key concepts (in plain language)
- **`wc -l`** — count lines (the most common).
- **`wc -w`** — count words.
- **`wc -c`** — count bytes; **`wc -m`** — count characters (matters for UTF-8).
- **`wc -L`** — length of the longest line.
- With multiple files, `wc` prints a per-file count plus a total.
- Reads stdin when given no file, so it shines at the end of pipes.

## Examples
```bash
wc -l file.txt            # lines in a file
ls | wc -l                # number of entries
grep error log | wc -l    # number of matching lines
wc -w essay.txt           # word count
wc *.txt                  # lines/words/bytes per file + total
```

## Bash vs Zsh Differences
**Same in both** — `wc` is an external program. (Note: to count files, `ls | wc -l`
behaves the same; in Zsh you could also do `print -l -- *(N) | wc -l`, but `wc`
itself is unchanged.)

