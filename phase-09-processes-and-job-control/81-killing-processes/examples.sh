#!/usr/bin/env bash
# 81 — Killing Processes (Bash) — we only kill OUR OWN sandbox processes.
set -uo pipefail

echo "=== list available signals ==="
kill -l | tr ' ' '\n' | grep -E 'INT|TERM|KILL|HUP' | head

echo "=== start a harmless background process we will stop ==="
sleep 60 &
pid=$!
echo "started sleep with PID $pid"
sleep 0.05
ps -p "$pid" -o pid,comm >/dev/null 2>&1 && echo "  it is running"

echo "=== polite termination with TERM (the default) ==="
kill "$pid"            # same as kill -TERM
wait "$pid" 2>/dev/null
echo "  process $pid terminated (status $?)"

echo "=== demonstrate KILL on another sandbox process ==="
sleep 60 &
pid2=$!
echo "started second sleep PID $pid2"
kill -9 "$pid2"        # force
wait "$pid2" 2>/dev/null
echo "  process $pid2 force-killed"

echo "=== by job spec ==="
sleep 60 &
echo "killing the most recent job with %%"
kill %% 2>/dev/null
wait 2>/dev/null
echo "done"

echo
echo "TIP: try TERM first; reserve 'kill -9' for processes that won't exit."

