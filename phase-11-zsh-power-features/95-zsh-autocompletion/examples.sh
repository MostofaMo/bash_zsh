#!/usr/bin/env bash
# 95 — Autocompletion (Bash view) — describes Bash's system; runs safely.
set -uo pipefail

echo "Bash completion uses the 'complete' builtin + the bash-completion package."
echo "Example: complete filenames for a custom command 'deploy':"
echo "  complete -f deploy"
echo
echo "List current completion specs (first few):"
complete -p 2>/dev/null | head -n 5 || echo "  (no specs / not interactive)"
echo
echo "Zsh's equivalent is the compsys system (compinit + zstyle) — see examples.zsh."

