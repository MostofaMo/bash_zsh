# 25 — Standard Streams (stdin, stdout, stderr)

## What it is
Every program has three default channels:
- **stdin (0)** — standard *input* (where it reads from; default: keyboard).
- **stdout (1)** — standard *output* (normal results; default: screen).
- **stderr (2)** — standard *error* (warnings/errors; default: screen too).

Redirection (topic 23) and pipes (topic 24) work by attaching these numbered
channels to files or to each other.

## Why it matters
Knowing that errors travel on a *separate* channel explains why `cmd > out.txt`
still shows errors on screen, and how to capture or silence them. It's essential
for writing well-behaved scripts and clean logs.

## Key concepts (in plain language)
- The numbers: **0 = stdin, 1 = stdout, 2 = stderr**.
- `>` is shorthand for `1>`; `2>` targets errors specifically.
- `&` in `2>&1` means "the file descriptor", i.e. "go where 1 currently goes".
- Well-behaved programs print results to stdout and diagnostics to stderr — so
  results can be piped while errors still reach you.

## Examples
```bash
echo "hi" 1> out.txt           # explicit stdout
ls /nope 2> err.txt            # capture stderr only
cmd 1> out.txt 2> err.txt      # split the two streams
cmd > all.txt 2>&1             # combine into one file
echo "oops" >&2                # print to stderr from a script
```

## Bash vs Zsh Differences
**Same in both.** The 0/1/2 stream model and `>&` syntax are POSIX and behave
identically. (Zsh's MULTIOS, from topic 23, can fan one stream to many files,
but the underlying stream model is the same.)

