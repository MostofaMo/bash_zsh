#!/usr/bin/env bash
# 79 — Viewing Processes (Bash)
set -uo pipefail

echo "=== a snapshot of a few processes (ps aux) ==="
ps aux | head -n 4

echo "=== this very script's own PID is \$\$ = $$ ==="
ps -p $$ -o pid,ppid,comm 2>/dev/null || ps -p $$

echo "=== find processes by name with pgrep ==="
# Almost certainly at least one shell is running:
pgrep -a sh 2>/dev/null | head -n 3 || echo "(no 'sh' matches)"

echo "=== top CPU consumers right now ==="
ps -eo pid,%cpu,%mem,comm --sort=-%cpu 2>/dev/null | head -n 5 \
  || ps aux | sort -k3 -nr | head -n 5

echo "=== count how many processes are running ==="
echo "total processes: $(ps -e --no-headers 2>/dev/null | wc -l || ps -e | wc -l)"

echo "=== live view (interactive) ==="
echo "   run 'top' (or 'htop') for a live, sortable view; press q to quit."

