# 40 — Tilde and Brace Expansion

## What it is
Two convenient expansions the shell performs before running a command:
- **Tilde expansion:** `~` becomes your home directory; `~user` becomes that
  user's home.
- **Brace expansion:** `{a,b,c}` and `{1..5}` generate multiple strings from one
  pattern — *before* any file matching happens.

## Why it matters
They save typing and prevent errors: build lists of files/dirs, ranges of
numbers, and reference home directories without hardcoding paths.

## Key concepts (in plain language)
- **`~`** = `$HOME`; **`~/dir`** = a path in your home; **`~root`** = root's home.
- **List braces:** `{red,green,blue}` → `red green blue`.
- **Range braces:** `{1..5}` → `1 2 3 4 5`; `{a..e}`; step `{0..10..2}`.
- **Combine:** `file{1..3}.txt`, `img.{jpg,png}`, nested `{a,b}{1,2}`.
- Brace expansion is pure text generation — it does **not** check if files exist
  (that's globbing, topic 14).

## Examples
```bash
cd ~                       # home
ls ~/Downloads             # path in home
echo {a,b,c}               # a b c
echo {1..5}                # 1 2 3 4 5
echo {0..10..2}            # 0 2 4 6 8 10
mkdir -p project/{src,test,docs}
touch report.{md,pdf,txt}
```

## Bash vs Zsh Differences
- **Tilde and brace expansion** — essentially identical in both.
- **Step ranges `{0..10..2}`** — supported in both (Bash 4+, Zsh).
- Tiny edge cases differ (e.g. zero-padding `{01..03}` works in both; some exotic
  nesting parses slightly differently), but for everyday use they behave the same.

