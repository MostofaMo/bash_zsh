#!/usr/bin/env bash
# 98 — Aliases & Functions (Bash) — normal aliases + functions only.
set -uo pipefail

echo "=== a normal alias (works in both shells) ==="
alias ll='ls -lah'
alias | grep '^alias ll' || true

echo "=== a function with arguments ==="
greet() { echo "Hello, ${1:-world}! You passed $# arg(s)."; }
greet
greet Ada

echo "=== mkcd: make a dir and cd into it (demo in a temp area) ==="
mkcd() { mkdir -p "$1" && cd "$1"; }
base="$(mktemp -d)"
( mkcd "$base/proj/sub" && echo "now in: $PWD" )

echo "=== Bash has NO global/suffix aliases ==="
echo "  'alias -g' and 'alias -s' are Zsh-only — see examples.zsh."

rm -rf "$base"

