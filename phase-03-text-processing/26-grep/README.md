# 26 — grep (Searching Text)

## What it is
**`grep`** searches text for lines matching a pattern and prints them. The name
comes from an old editor command `g/re/p` ("globally search a regular expression
and print"). It's the find-text-in-files workhorse.

## Why it matters
Searching logs, filtering command output, locating code, validating data — grep
is one of the most-used tools in any shell user's toolkit.

## Key concepts (in plain language)
- **`grep PATTERN file`** — print matching lines.
- **`-i`** ignore case, **`-v`** invert (non-matching), **`-n`** show line numbers,
  **`-c`** count matches, **`-r`** recurse into directories, **`-w`** whole word,
  **`-l`** list only filenames, **`-o`** print only the matched part.
- **`-E`** extended regex (`grep -E` = `egrep`), **`-F`** fixed strings (literal),
  **`--color=auto`** highlight matches.
- Patterns are *regular expressions* (topic 32): `^start`, `end$`, `a.b`, `[0-9]+`.

## Examples
```bash
grep error app.log              # lines containing "error"
grep -i error app.log           # case-insensitive
grep -rn TODO src/              # recursive, with line numbers
grep -v '^#' config.conf        # drop comment lines
grep -c warning app.log         # count matches
grep -Eo '[0-9]+' data.txt      # extract all numbers
```

## Bash vs Zsh Differences
**Same in both** — `grep` is an external program. (Tip: Zsh users sometimes use
its globbing to pre-select files, but the grep invocation is identical.)

