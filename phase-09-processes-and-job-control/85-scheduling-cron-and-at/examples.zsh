#!/usr/bin/env zsh
# 85 — Scheduling (Zsh) — cron/at are system tools, identical to Bash.
set -uo pipefail

echo "list crontab:"; crontab -l 2>/dev/null | head -n 3 || echo "(none)"
cat <<'EX'
Examples:
  0 2 * * *      daily 02:00
  */10 * * * *   every 10 minutes
  @reboot        at boot
One-off:  echo "task" | at 22:00
Tip: set SHELL=/bin/zsh at the top of the crontab if you need Zsh features.
EX

