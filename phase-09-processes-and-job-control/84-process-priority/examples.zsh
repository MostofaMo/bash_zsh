#!/usr/bin/env zsh
# 84 — Process Priority (Zsh) — identical external tools.
set -uo pipefail

ps -o pid,ni,comm -p $$ 2>/dev/null || true
nice -n 12 zsh -c 'echo "running at nice 12"'
echo "renice/ionice work exactly as in Bash."

