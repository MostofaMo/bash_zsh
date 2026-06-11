# 86 — System Info

## What it is
Commands that report **facts about the machine**: kernel and OS, hostname, uptime,
CPU, memory, and the current date/time.

## Why it matters
Scripts often need to behave differently per OS or architecture, and you frequently
want a quick health read of a box you just logged into.

## Key concepts (in plain language)
- **`uname -a`** — kernel, hostname, architecture in one line; `uname -s` = OS name,
  `uname -m` = machine (e.g. `x86_64`).
- **`hostname`** — the machine's name; **`hostnamectl`** on systemd systems shows more.
- **`uptime`** — how long the system has been up, plus load averages.
- **`/etc/os-release`** — sourceable file with `NAME`, `VERSION_ID`, etc.
- **`free -h`** — memory use in human units; **`nproc`** — number of CPU cores.
- **`date`** — current time; format with `+`, e.g. `date +%Y-%m-%d`.

## Examples
```bash
uname -a
cat /etc/os-release
uptime
free -h
nproc
date "+%Y-%m-%d %H:%M:%S"
```

## Bash vs Zsh Differences
**Same in both** — these are external programs. One small note: both shells expose
the machine type in a variable (`$OSTYPE`, `$MACHTYPE`); the values are set by the
shell at build time and are handy for OS branching without spawning `uname`.

