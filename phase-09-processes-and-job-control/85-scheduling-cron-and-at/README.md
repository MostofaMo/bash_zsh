# 85 — Scheduling (cron & at)

## What it is
- **cron** runs commands on a recurring schedule (every day, every 5 minutes, …)
  via a **crontab** (cron table).
- **at** runs a command **once** at a future time.
- **systemd timers** are a modern alternative on most Linux systems.

## Why it matters
Backups, log rotation, report generation, cleanup — anything that should happen
automatically on a schedule — is what cron is for. `at` handles one-off "do this
tonight" tasks.

## Key concepts (in plain language)
- **Edit your crontab:** `crontab -e`; **list:** `crontab -l`.
- **Five time fields:** `minute hour day-of-month month day-of-week` then the command.
  ```
  *   *   *   *   *   command
  │   │   │   │   └─ day of week (0–7, 0/7=Sun)
  │   │   │   └───── month (1–12)
  │   │   └───────── day of month (1–31)
  │   └───────────── hour (0–23)
  └───────────────── minute (0–59)
  ```
- `*` = every; `*/5` = every 5; ranges `1-5`; lists `1,15`.
- **at:** `echo "cmd" | at 22:00` or `at now + 1 hour`.
- Cron has a **minimal environment** — use full paths and set vars explicitly.

## Examples
```bash
crontab -l                       # list current jobs
# in `crontab -e`:
0 2 * * *      /home/me/backup.sh         # daily at 02:00
*/15 * * * *   /usr/bin/check.sh          # every 15 minutes
0 9 * * 1-5    /usr/bin/report.sh         # weekdays at 09:00
@reboot        /home/me/startup.sh        # at boot

echo "/usr/bin/cleanup" | at 23:30         # one-off tonight
atq                                         # list pending at jobs
```

## Bash vs Zsh Differences
**Same in both** — `crontab`, `cron`, `at`, and systemd timers are system tools,
independent of your shell. (Cron runs jobs under `/bin/sh` by default; set
`SHELL=/bin/bash` in the crontab if you need Bash features.)

