#!/usr/bin/env zsh
# 97 — History (Zsh) — demonstrate options against a TEMP histfile (your real one is untouched).
base="$(mktemp -d)"; cd "$base"

# Point history at a throwaway file for this demo.
HISTFILE="$base/demo_history"
HISTSIZE=1000
SAVEHIST=1000
setopt hist_ignore_all_dups hist_ignore_space extended_history

echo "Recommended ~/.zshrc history block:"
cat <<'CFG'
  HISTFILE=~/.zsh_history
  HISTSIZE=50000
  SAVEHIST=50000
  setopt share_history hist_ignore_all_dups hist_ignore_space extended_history
CFG

echo
echo "Add entries and save to the temp file:"
print -s "echo one"          # 'print -s' appends to history
print -s "echo two"
print -s "echo one"          # dup — would be ignored with ignore_all_dups in a live shell
fc -W                        # write history to HISTFILE
echo "temp histfile now has $(wc -l < "$HISTFILE" 2>/dev/null || echo 0) lines."

cd / && rm -rf "$base"

