#!/usr/bin/env zsh
# 71 — Traps and Signal Handling (Zsh)
set -uo pipefail

tmp="$(mktemp -d)"
trap 'echo "cleanup $tmp"; rm -rf "$tmp"' EXIT
echo "temp: $tmp"

# Portable trap form works in Zsh:
trap 'echo "caught INT"' INT

# DIFFERENCE: Zsh also supports special TRAP<SIG> functions:
TRAPHUP() { echo "got HUP via TRAPHUP function" }
echo "Defined TRAPINT-style function (Zsh-only feature)."

