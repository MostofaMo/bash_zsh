# 38 — Command Substitution

## What it is
**Command substitution** captures the output of a command and drops it into your
command line, like a value. Written `$(command)` (preferred) or with backticks
`` `command` ``.

## Why it matters
It's how you use one command's result inside another: name a file with today's
date, store a count in a variable, build dynamic arguments. Indispensable in
scripts.

## Key concepts (in plain language)
- **`$(command)`** — run `command`, substitute its stdout (trailing newlines
  trimmed). Nestable: `$(echo $(date))`.
- **`` `command` ``** — old form; works but harder to nest and read. Prefer `$(...)`.
- **Assign to a variable:** `now=$(date +%F)`.
- **Quote it** when used as one argument: `cp file "backup-$(date +%F).txt"`.
- Combine with arithmetic, loops, and pipes freely.

## Examples
```bash
echo "Today is $(date +%F)"
files=$(ls | wc -l); echo "$files files"
mkdir "release-$(date +%Y%m%d)"
for u in $(cut -d: -f1 /etc/passwd | head -3); do echo "user: $u"; done
echo "Kernel: $(uname -r)"
```

## Bash vs Zsh Differences
- **`$(...)` and backticks** — identical in both.
- **Word-splitting of the result differs (important!):** in **Bash**, an unquoted
  `$(cmd)` is split on whitespace into multiple words; in **Zsh** it is **not**
  split by default (it stays one word). To split in Zsh, quote-and-split
  explicitly with `${(f)...}` (by lines) or `=$(...)`/`$(=cmd)` patterns.
  ```bash
  for w in $(echo "a b c"); do echo "$w"; done
  # Bash: three iterations (a, b, c)
  # Zsh:  ONE iteration ("a b c"); use ${(s: :)"$(echo a b c)"} to split
  ```

