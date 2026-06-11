# 105 — Combining sed, awk & grep

## What it is
The three classic text tools used **together**: `grep` to *find* lines, `sed` to
*edit* them, `awk` to *compute* on fields. Knowing which to reach for — and how to
chain them — is core shell fluency.

## Why it matters
Each tool has a sweet spot. Picking the right one (and not overusing one for
everything) makes pipelines short, fast, and readable.

## Key concepts (in plain language)
- **grep** = search/filter. `-E` extended regex, `-o` only matches, `-c` count,
  `-v` invert, `-i` ignore case, `-P` Perl regex (where available).
- **sed** = stream edit. `s/old/new/g` substitute, `-n '5,10p'` print a range,
  `d` delete, `-i` edit in place.
- **awk** = field processor + tiny language. `-F` set delimiter, `$1..$NF` fields,
  `NR`/`NF`, patterns `{action}`, `BEGIN/END`, arithmetic, associative arrays.
- **Rule of thumb**: filtering → grep; simple substitution → sed; anything with
  *columns or math* → awk.

## Examples
```bash
grep -E '^ERROR' app.log | awk '{print $4}' | sort | uniq -c
sed -n '1,20p' file                  # print lines 1-20
awk -F: '$3>=1000 {print $1}' /etc/passwd
grep -o '[0-9]\+' file | awk '{s+=$1} END{print s}'   # sum all numbers
```

## Bash vs Zsh Differences
**Same in both** — these are external programs. One caveat: `sed -i` differs between
**GNU** sed (`sed -i 's/a/b/' f`) and **BSD/macOS** sed (`sed -i '' 's/a/b/' f`),
regardless of shell.

