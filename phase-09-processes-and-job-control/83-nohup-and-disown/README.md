# 83 — nohup and disown

## What it is
Ways to keep a process running after you log out or close the terminal.
**`nohup`** runs a command immune to hangups; **`disown`** detaches an already-
running job from the shell so closing it won't kill the job. Modern alternative:
terminal multiplexers (`tmux`/`screen`).

## Why it matters
By default, closing a terminal sends SIGHUP to its jobs, killing them. For long
tasks on a server (over SSH especially), you need them to survive disconnection.

## Key concepts (in plain language)
- **`nohup cmd &`** — ignore SIGHUP; output goes to `nohup.out` by default.
- **`disown %1`** — remove job 1 from the shell's job table (won't get SIGHUP).
- **`disown -h %1`** — keep it in the table but mark it to ignore HUP.
- **`cmd & disown`** — start and immediately detach.
- For interactive long jobs, **`tmux`** / **`screen`** are usually better: you can
  reattach later.
- Redirect output explicitly so it isn't lost: `nohup cmd >out.log 2>&1 &`.

## Examples
```bash
nohup ./long_task.sh >task.log 2>&1 &   # survives logout, logs to file
long_task & disown                       # detach the just-started job
disown -h %1                             # protect job 1 from HUP
tmux new -s work                         # start a reattachable session
```

## Bash vs Zsh Differences
- **`nohup`** is an external program — identical in both.
- **`disown`** is a shell builtin in both with the same core options (`-h`, `%n`),
  though Zsh's job-table messages differ slightly.
- Zsh has the **`&!`** shortcut: `cmd &!` starts a job *and* disowns it in one step
  (equivalent to `cmd & disown`). Bash has no such shorthand.

