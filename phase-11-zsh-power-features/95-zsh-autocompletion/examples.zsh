#!/usr/bin/env zsh
# 95 — Autocompletion (Zsh) — initialise and configure completion (safe to run).

echo "=== initialise the completion system ==="
autoload -Uz compinit && compinit -u 2>/dev/null && echo "compinit: ok" || echo "compinit: (already loaded?)"

echo "=== turn on a navigable menu ==="
zstyle ':completion:*' menu select
echo "menu select enabled."

echo "=== case-insensitive + partial matching ==="
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
echo "matcher-list set: now 'cd /u/lo/b<Tab>' can expand to /usr/local/bin."

echo "=== group matches with headers ==="
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%B%d%b'
echo "Try interactively: type 'ls -<Tab>' to see described option completions."

echo
echo "(Run this in an interactive zsh to actually press Tab.)"

