#!/usr/bin/env zsh
# 80 — Background and Foreground Jobs (Zsh) — same commands as Bash.
set -uo pipefail

( sleep 0.2; echo "background job done" ) &
echo "started background PID $!"
jobs
wait
echo "all jobs finished"
echo "Interactive: use & jobs fg bg Ctrl+Z exactly like Bash."

