# 84 — Process Priority (nice & renice)

## What it is
Linux schedules CPU time using **niceness** — how "nice" a process is to others.
Niceness ranges **-20 (highest priority)** to **+19 (lowest)**. **`nice`** starts
a command with a chosen niceness; **`renice`** changes a running process's.

## Why it matters
Keep a heavy background job (backup, video encode) from slowing your interactive
work by making it "nicer", or give an important task more CPU. There's also
**`ionice`** for disk I/O priority.

## Key concepts (in plain language)
- **Niceness:** higher number = *lower* priority (more generous to others).
  Default is `0`.
- **`nice -n 10 cmd`** — start `cmd` with niceness 10 (lower priority).
- **`renice -n 5 -p PID`** — change a running process's niceness.
- **Only root** can set *negative* niceness (higher priority).
- See niceness in `top` (NI column) or `ps -o ni`.
- **`ionice`** — analogous control for disk I/O scheduling.

## Examples
```bash
nice -n 19 ./backup.sh       # run a backup at lowest priority
nice -n 10 tar -czf big.tgz .
renice -n 5 -p 12345         # lower priority of a running process
sudo renice -n -5 -p 12345   # raise priority (needs root)
ps -o pid,ni,comm -p 12345   # check niceness
```

## Bash vs Zsh Differences
**Same in both** — `nice`, `renice`, `ionice` are external programs, identical
regardless of shell.

