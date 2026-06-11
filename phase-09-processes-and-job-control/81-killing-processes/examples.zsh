#!/usr/bin/env zsh
# 81 — Killing Processes (Zsh) — identical tools; we kill only our own jobs.
set -uo pipefail

sleep 60 &
pid=$!
echo "started PID $pid"
kill "$pid"            # TERM
wait "$pid" 2>/dev/null
echo "terminated"

echo "signals available: $(kill -l | wc -w) listed"
echo "pkill/killall work the same as in Bash."

