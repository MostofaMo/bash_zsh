# 07 — Filesystem Hierarchy

## What it is
On Linux/Unix everything lives under a single root, written `/`. There are no
"C:" drives — even external disks appear as folders under `/`. The standard
top-level folders each have a job (this is the *Filesystem Hierarchy Standard*).

## Why it matters
Knowing where things live means you can find programs, configs, logs, and your
own files without guessing — and you'll understand error messages that mention
paths like `/usr/bin` or `/var/log`.

## Key concepts (in plain language)
- **`/`** — the root of everything.
- **`/home/you`** — your personal files (a.k.a. `~`).
- **`/etc`** — system-wide configuration files.
- **`/usr/bin`, `/bin`** — installed programs (commands).
- **`/var/log`** — log files.
- **`/tmp`** — temporary scratch space (wiped on reboot).
- **`/root`** — the admin user's home (not the same as `/`).
- **`/dev`, `/proc`, `/sys`** — special "virtual" folders representing devices
  and kernel state.

## Examples
```bash
ls /                 # see the top-level layout
ls /home             # user homes
ls /etc | head       # config files
echo "$HOME"         # your home path
ls /var/log | head   # logs
```

## Bash vs Zsh Differences
**Same in both** — the filesystem layout is an operating-system feature, not a
shell feature. Bash and Zsh see the exact same `/`, `/etc`, `/home`, etc.

