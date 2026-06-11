#!/usr/bin/env zsh
# 36 — Config Files (Zsh) — inspects, does not modify your real config.

echo "=== Zsh startup files (order) and existence ==="
for f in ~/.zshenv ~/.zprofile ~/.zshrc ~/.zlogin ~/.zlogout; do
  [[ -e $f ]] && echo "  EXISTS: $f" || echo "  (none): $f"
done

echo
echo "Put env/PATH in ~/.zshenv (always runs); aliases/prompt in ~/.zshrc."
echo "Apply changes with:  source ~/.zshrc"

