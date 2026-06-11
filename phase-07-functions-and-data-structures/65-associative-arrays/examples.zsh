#!/usr/bin/env zsh
# 65 — Associative Arrays (Zsh)
set -uo pipefail

typeset -A capital          # REQUIRED in Zsh too
capital[France]=Paris
capital[Japan]=Tokyo

echo "Japan -> ${capital[Japan]}"

# DIFFERENCE: list keys with ${(k)...} in Zsh:
echo "keys:   ${(k)capital}"
echo "values: ${(v)capital}"
echo "count:  ${#capital}"

for c in ${(k)capital}; do
  echo "  $c => $capital[$c]"
done

# Frequency count:
typeset -A freq
for w in a b a c a b; do (( freq[$w]++ )); done
for w in ${(k)freq}; do echo "  $w: $freq[$w]"; done

