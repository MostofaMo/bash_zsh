# 79 — Viewing Processes

## What it is
Every running program is a **process** with a unique **PID** (process ID). Tools
to see them: **`ps`** (snapshot), **`top`/`htop`** (live view), **`pgrep`** (find
by name).

## Why it matters
Before you can manage, prioritize, or stop a program, you need to find it and read
its state, CPU/memory use, and PID.

## Key concepts (in plain language)
- **`ps aux`** — a snapshot of all processes (user, PID, %CPU, %MEM, command).
- **`ps -ef`** — another common format (with parent PID).
- **`top`** / **`htop`** — live, sortable, updating view (q to quit).
- **`pgrep name`** — print PIDs matching a name; **`pgrep -a`** shows the command.
- **`pidof prog`** — PID(s) of a named program.
- Key columns: **PID**, **%CPU**, **%MEM**, **STAT** (state), **COMMAND**.

## Examples
```bash
ps aux | head                 # snapshot
ps -ef | grep ssh             # find sshd-related processes
pgrep -a bash                 # PIDs + commands for bash
pidof firefox                 # PID(s) of firefox
top                           # live view (press q)
ps -o pid,%cpu,%mem,comm -ax | sort -k2 -nr | head   # top CPU users
```

## Bash vs Zsh Differences
**Same in both** — `ps`, `top`, `pgrep`, `pidof` are external programs, identical
regardless of shell.

