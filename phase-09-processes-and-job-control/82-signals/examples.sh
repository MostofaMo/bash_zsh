#!/usr/bin/env bash
# 82 — Signals (Bash)
set -uo pipefail

echo "=== the most common signals ==="
cat <<'SIG'
  1  HUP   hangup / reload config
  2  INT   interrupt (Ctrl+C)
  9  KILL  force kill (uncatchable)
 15  TERM  polite terminate (default)
 18  CONT  continue a stopped process
 19  STOP  stop (uncatchable pause)
 20  TSTP  terminal stop (Ctrl+Z)
SIG

echo "=== confirm numbers on THIS system ==="
for s in HUP INT KILL TERM; do
  printf '  SIG%-5s = %s\n' "$s" "$(kill -l "$s" 2>/dev/null || echo '?')"
done

echo "=== send STOP then CONT to a background job ==="
( while :; do sleep 0.05; done ) &
pid=$!
echo "started loop PID $pid"
kill -STOP "$pid"; echo "  sent STOP (paused)"
kill -CONT "$pid"; echo "  sent CONT (resumed)"
kill -TERM "$pid"; wait "$pid" 2>/dev/null; echo "  sent TERM (stopped)"

echo "=== handling a signal with trap (raise INT on ourselves safely) ==="
( trap 'echo "    handler: caught INT, exiting"; exit 0' INT
  kill -INT $$ 2>/dev/null; sleep 0.1 ) 2>/dev/null || true
echo "main continues"

