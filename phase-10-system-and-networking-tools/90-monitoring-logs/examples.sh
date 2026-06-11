#!/usr/bin/env bash
# 90 — Monitoring & Logs (Bash) — safe, self-contained; tails a temp file, not /var/log.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== disk space (df) ==="
df -h 2>/dev/null | head -n 5 || echo "(df unavailable)"

echo "=== size of the current temp dir (du) ==="
echo "demo data" > sample.txt
du -sh "$base"

echo "=== a quick memory snapshot ==="
free -h 2>/dev/null | head -n 2 || echo "(free unavailable)"

echo "=== 'tail -f' demo on a temp log (we generate lines, then stop) ==="
log="$base/app.log"
: > "$log"
# Writer: appends 3 lines in the background.
( for i in 1 2 3; do echo "line $i at $(date +%T)" >> "$log"; sleep 0.2; done ) &
writer=$!
# Follow for a bounded time, then stop — so the script always terminates.
timeout 1 tail -f "$log" 2>/dev/null || true
wait "$writer" 2>/dev/null || true
echo "final log contents:"; cat "$log"

echo "=== journalctl (systemd) — described, not run ==="
if command -v journalctl >/dev/null 2>&1; then
  echo "  journalctl -u ssh -n 20     # last 20 lines for a unit"
  echo "  journalctl -f               # follow live"
else
  echo "  (journalctl not present; check /var/log/* instead)"
fi

cd / && rm -rf "$base"

