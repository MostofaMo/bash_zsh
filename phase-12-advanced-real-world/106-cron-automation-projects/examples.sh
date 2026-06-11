#!/usr/bin/env bash
# 106 — Cron Automation Projects (Bash) — builds a cron-ready job in a TEMP file. Real crontab untouched.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

# 1) A robust, cron-friendly job script (absolute-path friendly, self-logging).
job="$base/healthcheck.sh"
cat > "$job" <<'JOB'
#!/usr/bin/env bash
set -euo pipefail
export PATH=/usr/local/bin:/usr/bin:/bin   # cron has a minimal PATH
log="${LOG:-/tmp/healthcheck.log}"
{
  echo "[$(date '+%F %T')] healthcheck running as $(id -un)"
  uptime
} >> "$log" 2>&1
JOB
chmod +x "$job"

echo "=== the job script ==="
cat "$job"

echo
echo "=== run it once to prove it works ==="
LOG="$base/hc.log" "$job"
echo "log now contains:"; cat "$base/hc.log"

echo
echo "=== build a crontab entry (written to a temp file, NOT installed) ==="
tmpcron="$base/mycron"
cat > "$tmpcron" <<CRON
# Run the healthcheck every 15 minutes, log output:
*/15 * * * * $job >> /tmp/healthcheck.log 2>&1
# Nightly backup at 03:00:
0 3 * * * /usr/local/bin/backup.sh >> /var/log/backup.log 2>&1
CRON
echo "proposed crontab:"; cat "$tmpcron"

echo
echo "To install it for real you WOULD run:  crontab \"$tmpcron\""
echo "(not doing that here — your real crontab is left alone.)"
echo "Your current real crontab (read-only):"
crontab -l 2>/dev/null | head -n 3 || echo "  (no crontab set, or cron unavailable)"

cd / && rm -rf "$base"

