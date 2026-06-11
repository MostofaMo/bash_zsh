#!/usr/bin/env bash
# 02 — Bash vs Zsh Overview (Bash)

# Loops, conditionals, and pipes are IDENTICAL across the two shells:
for i in 1 2 3; do
  echo "Bash loop iteration: $i"
done

# Arrays exist in both, but Bash indexes from 0:
arr=(apple banana cherry)
echo "Bash arr[0] = ${arr[0]}"   # apple
echo "Bash arr[1] = ${arr[1]}"   # banana

# Unquoted variables are word-split in Bash (a classic gotcha):
phrase="one two three"
set -- $phrase            # splits into 3 positional params
echo "Bash split count: $#"   # 3

