# 76 — Logging

## What it is
Recording what a script does — timestamps, levels (INFO/WARN/ERROR), and messages
— to the terminal and/or a file, so you can see progress and diagnose failures
after the fact.

## Why it matters
Cron jobs and long-running scripts run unattended. Without logs you have no idea
what happened. Good logging is the difference between "it broke" and "it broke at
03:14 because the disk was full."

## Key concepts (in plain language)
- A simple **`log` function** that prefixes a timestamp and level.
- Send normal logs to **stdout**, errors/warnings to **stderr**.
- Write to a **file** with `>>`; show on screen *and* save with `tee`.
- Redirect a whole script's output to a log: `exec >> app.log 2>&1`.
- The **`logger`** command sends messages to the system journal (syslog/journald).
- Include context: time, level, maybe the script name and PID.

## Examples
```bash
log()  { echo "$(date '+%F %T') [INFO]  $*"; }
warn() { echo "$(date '+%F %T') [WARN]  $*" >&2; }
err()  { echo "$(date '+%F %T') [ERROR] $*" >&2; }

log "starting"          # to screen
log "done" >> app.log   # to a file
exec >> run.log 2>&1    # everything from here goes to run.log
logger -t myscript "started"   # to the system journal
```

## Bash vs Zsh Differences
**Same in both.** Logging is built from `echo`/`printf`, redirection, `date`,
`tee`, and `logger` — all shell-agnostic. The `log()` helper works identically in
Bash and Zsh.

