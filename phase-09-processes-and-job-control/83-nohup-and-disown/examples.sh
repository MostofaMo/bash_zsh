#!/usr/bin/env bash
# 83 — nohup and disown (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== nohup: run a command immune to hangup, logging to a file ==="
nohup bash -c 'echo "hello from a nohup job"; sleep 0.2' >task.log 2>&1 &
pid=$!
echo "started nohup job PID $pid (output -> task.log)"
wait "$pid" 2>/dev/null
echo "--- task.log ---"; cat task.log

echo "=== disown: detach an already-running background job ==="
sleep 0.2 &
job_pid=$!
echo "started job PID $job_pid"
disown "$job_pid" 2>/dev/null || disown %% 2>/dev/null || true
echo "disowned — it will keep running even if this shell closes"
wait 2>/dev/null || true

echo
echo "=== cheat sheet ==="
cat <<'TIPS'
  nohup cmd >out.log 2>&1 &   run, survive logout, capture output
  cmd & disown                start then detach
  disown -h %1                keep job but ignore HUP
  tmux new -s work            best for interactive long jobs (reattach later)
TIPS

cd / && rm -rf "$base"

