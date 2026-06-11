#!/usr/bin/env bash
# 38 — Command Substitution (Bash)
set -uo pipefail

echo "=== basic: drop a command's output into a string ==="
echo "Today is $(date +%F) and the kernel is $(uname -r)"

echo "=== store output in a variable ==="
count=$(ls /etc | wc -l)
echo "/etc has $count entries"

echo "=== build a dynamic filename ==="
name="backup-$(date +%Y%m%d).tar"
echo "Would create: $name"

echo "=== nesting ==="
echo "Outer sees: $(echo "inner result: $(hostname)")"

echo "=== Bash splits unquoted substitutions into words ==="
for w in $(echo "alpha beta gamma"); do
  echo "word: $w"
done

echo "=== backticks work too (but \$() is preferred) ==="
echo "user: `whoami`"

