# 81 — Killing Processes

## What it is
Stopping a process by sending it a **signal** with `kill`, `pkill`, or `killall`.
Despite the name, `kill` just *sends a signal* — usually a polite "please
terminate" (TERM), sometimes a forceful "stop now" (KILL).

## Why it matters
Frozen apps, runaway scripts, and stuck servers need to be stopped. Doing it
gracefully (TERM) lets programs clean up; the nuclear option (KILL) is a last
resort.

## Key concepts (in plain language)
- **`kill PID`** — send SIGTERM (15): polite request to terminate.
- **`kill -9 PID`** / `kill -KILL` — SIGKILL: cannot be caught/ignored, immediate.
- **`kill -l`** — list signal names/numbers.
- **`pkill name`** — kill by process name; **`pkill -f pattern`** matches the full
  command line.
- **`killall name`** — kill all processes with that exact name.
- **Escalation rule:** try TERM first; only use KILL if it won't die.

## Examples
```bash
kill 12345           # ask process 12345 to terminate (TERM)
kill -TERM 12345     # explicit TERM
kill -9 12345        # force kill (KILL) — last resort
pkill firefox        # kill by name
pkill -f "python app.py"   # match the full command line
killall sleep        # kill every 'sleep'
```

## Bash vs Zsh Differences
**Same in both** — `kill` (also a shell builtin that mirrors the external),
`pkill`, `killall` behave identically. You can also `kill %1` (a job spec) in
both shells.

