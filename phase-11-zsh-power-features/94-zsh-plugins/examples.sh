#!/usr/bin/env bash
# 94 — Zsh Plugins (Bash view) — informational only.
set -uo pipefail

echo "Popular Zsh plugins and what they do:"
echo "  zsh-syntax-highlighting  - colours commands as you type"
echo "  zsh-autosuggestions      - fish-style history ghost text"
echo "  zsh-completions          - extra completion definitions"
echo "  z / zoxide               - jump to frequent directories"
echo
echo "Bash's closest single project is 'ble.sh' (line editor with highlighting)."
echo
echo "Are any plugin dirs already on this machine?"
for d in "$HOME/.zsh/zsh-autosuggestions" "$HOME/.zsh/zsh-syntax-highlighting" \
         "$HOME/.oh-my-zsh/plugins"; do
  [[ -e "$d" ]] && echo "  found: $d"
done
echo "(none listed above is fine — they're installed on demand.)"

