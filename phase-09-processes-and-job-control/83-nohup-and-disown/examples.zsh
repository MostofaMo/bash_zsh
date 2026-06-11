#!/usr/bin/env zsh
# 83 — nohup and disown (Zsh)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

nohup zsh -c 'echo hi; sleep 0.1' >task.log 2>&1 &
wait 2>/dev/null
echo "--- task.log ---"; cat task.log

# DIFFERENCE: Zsh's &! starts AND disowns in one step:
echo "=== Zsh &! shortcut ==="
sleep 0.1 &!
echo "started a detached job with '&!' (Zsh-only; Bash uses 'cmd & disown')"
wait 2>/dev/null || true
cd / && rm -rf "$base"

