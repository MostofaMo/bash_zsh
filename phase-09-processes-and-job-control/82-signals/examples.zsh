#!/usr/bin/env zsh
# 82 — Signals (Zsh) — identical OS signals and commands.
set -uo pipefail

echo "INT=$(kill -l INT)  TERM=$(kill -l TERM)  KILL=$(kill -l KILL)"

( while :; do sleep 0.05; done ) &
pid=$!
kill -STOP "$pid"; echo "paused $pid"
kill -CONT "$pid"; echo "resumed"
kill -TERM "$pid"; wait "$pid" 2>/dev/null; echo "terminated"

