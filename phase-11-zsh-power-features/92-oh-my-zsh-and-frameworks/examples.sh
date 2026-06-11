#!/usr/bin/env bash
# 92 — Oh My Zsh & Frameworks (Bash view) — informational; nothing is installed.
set -uo pipefail

echo "Zsh frameworks are Zsh-only. The Bash analogues:"
echo "  - Oh My Zsh   -> bash-it  (https://github.com/Bash-it/bash-it)"
echo "  - prompt      -> Starship works in BOTH bash and zsh"
echo
echo "Is Oh My Zsh present on this machine?"
if [[ -d "$HOME/.oh-my-zsh" ]]; then
  echo "  yes: $HOME/.oh-my-zsh"
else
  echo "  no (~/.oh-my-zsh not found) — that's expected if you haven't installed it."
fi
echo
echo "Is zsh itself installed?"
command -v zsh >/dev/null 2>&1 && echo "  zsh: $(command -v zsh)" || echo "  zsh: not installed"

