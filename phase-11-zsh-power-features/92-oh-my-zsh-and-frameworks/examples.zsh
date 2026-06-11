#!/usr/bin/env zsh
# 92 — Oh My Zsh & Frameworks (Zsh) — inspect, don't install.
# Run this in zsh. It only reports state; it changes nothing.
setopt no_unset 2>/dev/null

echo "ZSH var (set by Oh My Zsh): ${ZSH:-<unset>}"
echo "Current theme: ${ZSH_THEME:-<none set>}"
if [[ -n "${plugins:-}" ]]; then
  echo "Enabled OMZ plugins: ${plugins[*]}"
else
  echo "No 'plugins' array set (no Oh My Zsh, or none enabled)."
fi
if [[ -d "$HOME/.oh-my-zsh" ]]; then
  echo "Oh My Zsh dir present: $HOME/.oh-my-zsh"
else
  echo "Tip: install with the official script, then edit ~/.zshrc."
fi

