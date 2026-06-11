# 24 — Pipes

## What it is
A **pipe** (`|`) connects the output of one command directly to the input of the
next, with no temporary file. You build a little assembly line where data flows
left to right through small, focused tools.

## Why it matters
This is the heart of the Unix philosophy: tiny programs that each do one thing,
combined into powerful one-liners. Once pipes click, the whole shell opens up.

## Key concepts (in plain language)
- **`a | b`** — `a`'s standard output becomes `b`'s standard input.
- Chain as many as you like: `a | b | c | d`.
- Each stage runs concurrently; data streams through.
- Only standard *output* flows by default; add `2>&1` or `|&` to include errors.
- Combine with `grep`, `sort`, `uniq`, `wc`, `head`, `cut`, `awk`, `sed`.

## Examples
```bash
ls | wc -l                       # count files
cat access.log | grep 404        # only 404 lines
ps aux | grep firefox            # find a process
sort names.txt | uniq            # sorted, de-duplicated
history | grep git | tail -n 5   # recent git commands
du -h | sort -h | tail           # biggest items
```

## Bash vs Zsh Differences
- **`|`** — identical in both.
- **`|&`** (pipe stdout *and* stderr) — works in both Bash (4+) and Zsh.
- **Subtle scope difference:** in Bash, each pipe stage runs in a *subshell*, so
  variables set in the last stage don't survive (`echo x | read v; echo $v` is
  empty). Zsh runs the **last** pipe stage in the *current* shell, so that same
  snippet sets `v`. (Bash can opt in with `shopt -s lastpipe` in non-interactive
  shells.) Covered more in topic 77 (subshells).

