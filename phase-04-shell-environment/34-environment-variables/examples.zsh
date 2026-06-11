#!/usr/bin/env zsh
# 34 — Environment Variables (Zsh)
set -uo pipefail

echo "HOME=$HOME  USER=${USER:-$(whoami)}  SHELL=$SHELL"
printenv | sort | head -n 5

export GREETING="hi from zsh env"
zsh -c 'echo "child sees: $GREETING"'

# DIFFERENCE: Zsh ties $PATH to a lowercase array `path` you can edit as a list:
echo "=== Zsh path array ==="
typeset -U path                 # keep PATH unique (no duplicates)
path=("$HOME/bin" $path)        # prepend like an array
echo "PATH now starts with: ${PATH%%:*}"

