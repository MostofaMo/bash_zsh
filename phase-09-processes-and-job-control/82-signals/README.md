# 82 — Signals

## What it is
**Signals** are the operating system's way of notifying a process that something
happened — an interrupt, a request to terminate, a child finishing, etc. Each has
a name (`SIGINT`) and number (`2`). Processes can **handle**, **ignore**, or be
**killed** by them (topic 71 covers handling via `trap`).

## Why it matters
Understanding signals explains Ctrl+C, graceful shutdowns, config reloads, and why
`kill -9` is special. It connects job control, killing, and traps into one model.

## Key concepts (in plain language)
- **Common signals:**
  - **SIGINT (2)** — interrupt (Ctrl+C).
  - **SIGTERM (15)** — polite terminate (default `kill`).
  - **SIGKILL (9)** — force kill; **cannot** be caught or ignored.
  - **SIGHUP (1)** — hangup/terminal closed; often "reload config" for daemons.
  - **SIGSTOP/SIGCONT** — pause/resume (Ctrl+Z is SIGTSTP).
  - **SIGCHLD** — a child process changed state.
- **Send one:** `kill -SIGNAL pid` (e.g. `kill -HUP`).
- **Handle one:** `trap 'handler' SIGNAL` (topic 71).
- **`kill -l`** lists them all.

## Examples
```bash
kill -l                 # list signals
kill -INT  $pid         # like Ctrl+C
kill -HUP  $pid         # reload config (by convention)
kill -STOP $pid; kill -CONT $pid   # pause then resume
trap 'echo caught' INT  # handle SIGINT
```

## Bash vs Zsh Differences
**Same in both** — signals are an OS concept; `kill`, `kill -l`, and `trap` use
the same signal names/numbers. (Zsh's optional `TRAP<SIG>()` functions are an
extra *handling* convenience, covered in topic 71, not a difference in signals.)

