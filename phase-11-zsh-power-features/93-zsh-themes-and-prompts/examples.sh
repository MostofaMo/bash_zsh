#!/usr/bin/env bash
# 93 — Prompts (Bash) — shows Bash PS1 escapes (safe: we don't overwrite your prompt).
set -uo pipefail

echo "Bash builds its prompt from PS1 with backslash escapes:"
echo '  \u = user   \h = host   \w = cwd   \$ = $/#   \[\e[..m\] = color'
echo
echo "Example PS1 value (not applied to your shell):"
example='\[\e[32m\]\u@\h\[\e[0m\] \[\e[34m\]\w\[\e[0m\] \$ '
printf '  PS1=%q\n' "$example"
echo
echo "Show last-exit-status in Bash prompt via PROMPT_COMMAND, e.g.:"
echo '  PROMPT_COMMAND='\''rc=$?; PS1="[$rc] \w \$ "'\'
echo
echo "Your current PS1 is: ${PS1:-<not exported to scripts>}"

