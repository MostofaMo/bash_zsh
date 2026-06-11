#!/usr/bin/env zsh
# 90 — Monitoring & Logs (Zsh) — same tools; bounded tail demo.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

df -h 2>/dev/null | head -n 3
log="$base/app.log"; : > "$log"
( for i in 1 2 3; do print "line $i" >> "$log"; sleep 0.2; done ) &
w=$!
timeout 1 tail -f "$log" 2>/dev/null || true
wait $w 2>/dev/null || true
cat "$log"
cd / && rm -rf "$base"

