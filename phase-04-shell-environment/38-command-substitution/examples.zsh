#!/usr/bin/env zsh
# 38 — Command Substitution (Zsh)
set -uo pipefail

echo "Today is $(date +%F), kernel $(uname -r)"
count=$(ls /etc | wc -l); echo "/etc entries: $count"

# DIFFERENCE: Zsh does NOT word-split an unquoted $(...) by default.
echo "=== one word in Zsh ==="
for w in $(echo "alpha beta gamma"); do
  echo "iteration: [$w]"     # prints ONE line: [alpha beta gamma]
done

echo "=== to split in Zsh, be explicit ==="
for w in ${(s: :)"$(echo alpha beta gamma)"}; do
  echo "split word: $w"      # now three iterations
done

echo "=== split by LINES with \${(f)...} ==="
for line in ${(f)"$(printf 'one\ntwo\nthree\n')"}; do
  echo "line: $line"
done

