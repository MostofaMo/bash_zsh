#!/usr/bin/env bash
# 85 — Scheduling (Bash)
# We don't modify your real crontab; we explain and show the syntax safely.
set -uo pipefail

echo "=== crontab field layout ==="
cat <<'CRON'
  ┌── minute (0-59)
  │ ┌── hour (0-23)
  │ │ ┌── day of month (1-31)
  │ │ │ ┌── month (1-12)
  │ │ │ │ ┌── day of week (0-7, 0/7=Sunday)
  │ │ │ │ │
  * * * * *  command-to-run
CRON

echo "=== common schedules ==="
cat <<'EX'
  0 2 * * *        every day at 02:00
  */15 * * * *     every 15 minutes
  0 */6 * * *      every 6 hours
  0 9 * * 1-5      weekdays at 09:00
  30 23 1 * *      23:30 on the 1st of each month
  @reboot          once, at every boot
  @daily           shorthand for 0 0 * * *
EX

echo "=== inspect (read-only) your current crontab ==="
crontab -l 2>/dev/null | head -n 5 || echo "  (no crontab set, or cron not installed)"

echo "=== add a job non-interactively (DEMO with a temp crontab) ==="
# We build a sample crontab in a temp file rather than touching the real one:
tmpcron="$(mktemp)"
{ crontab -l 2>/dev/null; echo "0 3 * * * /home/me/backup.sh"; } > "$tmpcron"
echo "would install this crontab:"; cat "$tmpcron"
echo "(to really install: crontab \"$tmpcron\")"
rm -f "$tmpcron"

echo "=== one-off jobs with at ==="
cat <<'AT'
  echo "/usr/bin/cleanup.sh" | at 23:30     # tonight at 23:30
  at now + 2 hours                          # interactive entry
  atq                                       # list pending jobs
  atrm 3                                    # remove job 3
AT

echo "=== reminder: cron has a minimal PATH/env ==="
echo "  Use absolute paths and set needed variables inside the script or crontab."

