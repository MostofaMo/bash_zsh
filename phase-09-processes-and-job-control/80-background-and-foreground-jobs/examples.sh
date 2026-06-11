#!/usr/bin/env bash
# 80 — Background and Foreground Jobs (Bash)
# Job control is interactive; in a script we demonstrate with real background jobs.
set -uo pipefail

echo "=== start two background jobs ==="
( sleep 0.3; echo "  job A finished" ) &
jobA=$!
( sleep 0.2; echo "  job B finished" ) &
jobB=$!
echo "started job A (PID $jobA) and job B (PID $jobB)"

echo "=== \$! holds the PID of the most recent background job ==="
echo "most recent background PID: $!"

echo "=== list current jobs ==="
jobs

echo "=== wait for a specific job, then all ==="
wait "$jobB"; echo "  (waited for B)"
wait;         echo "  (all background jobs done)"

echo
echo "=== interactive cheatsheet ==="
cat <<'TIPS'
  long-command &     run in background
  jobs               list jobs (%1, %2, ...)
  Ctrl+Z             suspend the foreground job
  bg %1              resume job 1 in the background
  fg %1              bring job 1 to the foreground
  kill %1            terminate job 1
TIPS

