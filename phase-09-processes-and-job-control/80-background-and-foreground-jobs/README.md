# 80 — Background and Foreground Jobs

## What it is
**Job control** lets one terminal run several commands and switch between them.
Run a command in the **background** (`&`) so you get your prompt back; bring it to
the **foreground** (`fg`) to interact; **suspend** the foreground job with Ctrl+Z.

## Why it matters
Run a long task while you keep working, manage several tasks in one terminal, and
recover a job you accidentally suspended.

## Key concepts (in plain language)
- **`cmd &`** — start in the background; shell prints `[job] PID`.
- **`jobs`** — list this shell's jobs (with `%1`, `%2` job numbers).
- **`fg %1`** — bring job 1 to the foreground. **`bg %1`** — resume it in background.
- **Ctrl+Z** — suspend the foreground job (then `bg` or `fg`).
- **`%1`, `%name`, `%%`** (current) — ways to refer to jobs.
- **`wait`** — pause until background jobs finish (great in scripts).

## Examples
```bash
sleep 30 &           # background; prompt returns
jobs                 # [1]+ Running sleep 30 &
fg %1                # bring it to the foreground
# (Ctrl+Z to suspend, then:)
bg %1                # resume in background
wait                 # wait for all background jobs
```

## Bash vs Zsh Differences
- **`&`, `jobs`, `fg`, `bg`, Ctrl+Z, `wait`, `%n`** — all work in both, same syntax.
- Zsh's job-control messages and some defaults (e.g. it warns about running jobs
  on exit, and `disown` behavior) differ slightly, but the everyday commands are
  identical.

