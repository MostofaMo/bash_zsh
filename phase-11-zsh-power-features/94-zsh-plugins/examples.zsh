#!/usr/bin/env zsh
# 94 — Zsh Plugins (Zsh) — detect and conditionally load (safe).
# Sourcing a missing file is guarded so this never errors.

try_source() {
  local f="$1"
  if [[ -r "$f" ]]; then
    source "$f" && echo "loaded: $f"
  else
    echo "not present (skipped): $f"
  fi
}

echo "=== attempt to load common plugins if installed ==="
try_source "$HOME/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh"
try_source "/usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
# Highlighting should be sourced LAST in a real .zshrc:
try_source "$HOME/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
try_source "/usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

echo
echo "Reminder: order matters — autosuggestions first, highlighting last."

