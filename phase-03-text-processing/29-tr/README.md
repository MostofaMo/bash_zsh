# 29 — tr (Translate Characters)

## What it is
**`tr`** ("translate") transforms or deletes individual characters as text
streams through it. It reads stdin and writes stdout — it does not take a
filename, so you pipe into it or use `<`.

## Why it matters
Quick character-level fixes: change case, swap delimiters, strip unwanted
characters, squeeze repeats, or split text into one-word-per-line for counting.

## Key concepts (in plain language)
- **`tr SET1 SET2`** — replace each char in SET1 with the matching char in SET2.
- **`tr 'a-z' 'A-Z'`** — uppercase. Or use classes: `tr '[:lower:]' '[:upper:]'`.
- **`tr -d SET`** — delete characters in SET.
- **`tr -s SET`** — squeeze runs of SET into a single character.
- **`tr -c SET ...`** — complement (everything NOT in SET).
- Works only on single characters — for words/patterns use `sed`/`awk`.

## Examples
```bash
echo "hello" | tr 'a-z' 'A-Z'        # HELLO
echo "a,b,c" | tr ',' '\n'           # one per line
echo "h e l l o" | tr -d ' '         # remove spaces
echo "aaa   bbb" | tr -s ' '         # squeeze spaces
tr -cd '[:alnum:]\n' < messy.txt     # keep only letters/digits/newlines
```

## Bash vs Zsh Differences
**Same in both** — `tr` is an external program. (Reminder: `tr` reads stdin, so
`tr ... < file` or `cmd | tr ...`; you can't pass a filename directly.)

