#!/usr/bin/env zsh
# 02 — Bash vs Zsh Overview (Zsh)

# Same loop, same output — shared syntax:
for i in 1 2 3; do
  echo "Zsh loop iteration: $i"
done

# DIFFERENCE: Zsh arrays index from 1, not 0:
arr=(apple banana cherry)
echo "Zsh arr[1] = ${arr[1]}"   # apple  (Bash would say banana!)
echo "Zsh arr[2] = ${arr[2]}"   # banana

# DIFFERENCE: Zsh does NOT word-split unquoted scalars by default:
phrase="one two three"
set -- $phrase            # stays as ONE word in Zsh
echo "Zsh split count: $#"    # 1  (Bash would say 3!)

