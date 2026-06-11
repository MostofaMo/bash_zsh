# 23 — Redirection

## What it is
By default a command reads from your keyboard and writes to your screen.
**Redirection** reroutes those streams to/from files: send output to a file,
append to a log, or feed a file in as input.

## Why it matters
Saving output, building log files, separating errors from normal output, and
chaining tools all depend on redirection. It's a core building block of scripting.

## Key concepts (in plain language)
- **`>`** — send standard output to a file (overwrites).
- **`>>`** — append standard output to a file.
- **`<`** — read standard input from a file.
- **`2>`** — redirect standard *error* (stream 2).
- **`2>&1`** — send errors to wherever output is going.
- **`&>file`** — both output and error to a file (Bash/Zsh shortcut).
- **`/dev/null`** — the "trash can"; discard whatever you send there.

## Examples
```bash
ls > files.txt           # save output (overwrite)
echo "new line" >> log   # append
sort < unsorted.txt      # read input from a file
cmd 2> errors.txt        # capture only errors
cmd > out.txt 2>&1       # output AND errors into out.txt
cmd &> all.txt           # same, shorthand
cmd 2>/dev/null          # silence errors
```

## Bash vs Zsh Differences
- **`> >> < 2> 2>&1 &>`** — all the same in both.
- **Zsh MULTIOS:** Zsh can redirect one stream to *several* files at once, and
  even multiple inputs:
  ```bash
  echo hi > a.txt > b.txt    # Zsh writes BOTH files; Bash only the last
  ```
- **Clobber protection:** both support `set -o noclobber` so `>` won't overwrite
  an existing file (use `>|` to force). Behavior is the same.

