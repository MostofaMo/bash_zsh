#!/usr/bin/env zsh
# 79 — Viewing Processes (Zsh) — identical external tools.
set -uo pipefail

ps aux | head -n 3
echo "this script's PID: $$"
ps -p $$ -o pid,comm 2>/dev/null || true
echo "shells running:"; pgrep -a sh 2>/dev/null | head -n 3 || echo none

