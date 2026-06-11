#!/usr/bin/env zsh
# 106 — Cron Automation Projects (Zsh) — same caveats; demo with a temp file only.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

tmpcron="$base/cron.txt"
cat > "$tmpcron" <<'CRON'
# zsh script via cron: cron ignores ~/.zshrc, so set PATH inside the script
0 2 * * * /home/me/bin/report.zsh >> /tmp/report.log 2>&1
CRON
echo "proposed (not installed):"; cat "$tmpcron"
echo "install with: crontab $tmpcron   (skipped here)"
crontab -l 2>/dev/null | head -n 2 || echo "(no crontab)"

cd / && rm -rf "$base"

