# 106 — Cron Automation Projects

## What it is
Scheduling your automation scripts to run **on a timetable** with `cron` (and
`systemd` timers as the modern alternative). This topic focuses on building *reliable*
scheduled jobs, not just the syntax.

## Why it matters
A backup that only runs when you remember isn't a backup. Cron turns a working script
into a dependable, hands-off service.

## Key concepts (in plain language)
- **crontab line**: `min hour dom mon dow  command` (5 fields + command).
  `0 3 * * *` = 3:00 AM daily; `*/15 * * * *` = every 15 min.
- **Edit**: `crontab -e`; **list**: `crontab -l`. Each user has their own.
- **Environment is minimal**: cron has a bare `PATH` and no aliases — use **absolute
  paths** and set vars explicitly.
- **Capture output**: redirect to a log, e.g. `>> /var/log/job.log 2>&1`, or mail is
  sent to you by default.
- **systemd timers**: a `.timer` + `.service` pair — better logging (journalctl),
  dependencies, and `OnCalendar=` schedules.

## Examples
```cron
# m h dom mon dow  command
0 3 * * *   /usr/local/bin/backup.sh >> /var/log/backup.log 2>&1
*/15 * * * * /usr/local/bin/healthcheck.sh
@reboot     /usr/local/bin/startup.sh
```

## Bash vs Zsh Differences
**Same in both** — cron runs whatever interpreter your script's shebang names; it does
not use your interactive shell. Critically, **none of your `.bashrc`/`.zshrc` is
loaded**, so don't rely on aliases or PATH tweaks — define everything in the script.

