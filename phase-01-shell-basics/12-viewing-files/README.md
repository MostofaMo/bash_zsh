# 12 — Viewing Files

## What it is
Reading a file's contents without opening an editor. The core tools:
`cat`, `less`, `head`, `tail`, and `nl`.

## Why it matters
You constantly need to *peek* at files — configs, logs, scripts, data — quickly
and without risk of accidental edits. Each tool suits a different size and need.

## Key concepts (in plain language)
- **`cat file`** — dump the whole file to the screen (best for short files).
- **`less file`** — scrollable pager for big files (`q` quits, `/` searches,
  `G` jumps to end, `g` to start).
- **`head file`** — first 10 lines (`-n 5` for five).
- **`tail file`** — last 10 lines. **`tail -f`** follows a growing file (logs!).
- **`nl file`** — show with line numbers.
- **`cat -n`** — number lines too.

## Examples
```bash
cat notes.txt            # whole file
head -n 5 big.log        # first 5 lines
tail -n 20 big.log       # last 20 lines
tail -f app.log          # live-follow a log
less /etc/services       # scroll a long file (press q to quit)
nl script.sh             # numbered lines
```

## Bash vs Zsh Differences
**Same in both.** `cat`, `less`, `head`, `tail`, `nl` are all external programs
and behave identically. The only shell-flavored convenience: Zsh lets you set up
"suffix aliases" so that typing a filename like `notes.txt` opens it in a chosen
viewer — but that's optional sugar, not a difference in the tools themselves.

