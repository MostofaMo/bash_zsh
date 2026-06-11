#!/usr/bin/env bash
# 84 — Process Priority (Bash)
set -uo pipefail

echo "=== default niceness of this shell ==="
ps -o pid,ni,comm -p $$ 2>/dev/null || nice

echo "=== start a command with lower priority (nice 15) ==="
nice -n 15 bash -c 'echo "  I am running nicely"; ps -o ni,comm -p $$ 2>/dev/null || true'

echo "=== renice a running background process (raising the number) ==="
sleep 5 &
pid=$!
echo "started PID $pid with niceness $(ps -o ni= -p "$pid" 2>/dev/null | tr -d ' ')"
renice -n 10 -p "$pid" >/dev/null 2>&1 && \
  echo "  renamed to niceness $(ps -o ni= -p "$pid" 2>/dev/null | tr -d ' ')" || \
  echo "  (renice may need permission for some changes)"
kill "$pid" 2>/dev/null; wait "$pid" 2>/dev/null

echo
cat <<'TIPS'
Remember:
  niceness -20 = highest priority, +19 = lowest, 0 = default.
  Only root may set NEGATIVE niceness (give MORE CPU).
  nice -n N cmd       start a command at niceness N
  renice -n N -p PID  change a running process
  ionice -c3 cmd      run cmd with idle disk I/O priority
TIPS

