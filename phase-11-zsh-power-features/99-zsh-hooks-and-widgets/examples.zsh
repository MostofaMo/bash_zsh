#!/usr/bin/env zsh
# 99 — Hooks & Widgets (Zsh) — register hooks safely (they fire in an interactive shell).

echo "=== register a chpwd hook (announces directory changes) ==="
autoload -Uz add-zsh-hook
announce_pwd() { print -P "  [hook] now in %~"; }
add-zsh-hook chpwd announce_pwd
echo "registered. In an interactive shell, 'cd /tmp' would print the hook line."

echo "=== trigger it manually by changing directory in this script ==="
base="$(mktemp -d)"
cd "$base" && announce_pwd     # call directly so non-interactive runs show output
cd /

echo "=== a precmd hook ==="
prompt_note() { : "would update prompt here"; }
add-zsh-hook precmd prompt_note
echo "registered precmd hook (runs before each prompt in interactive use)."

echo "=== define a ZLE widget bound to Ctrl-G ==="
insert-date() { LBUFFER+="$(date +%F)"; }
zle -N insert-date 2>/dev/null && bindkey '^G' insert-date 2>/dev/null \
  && echo "bound Ctrl-G to insert today's date (interactive only)." \
  || echo "(ZLE only active in interactive shells — binding skipped here.)"

rm -rf "$base"

