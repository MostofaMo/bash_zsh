#!/usr/bin/env bash
# 59 — break and continue (Bash)
set -uo pipefail

echo "=== continue: skip even numbers ==="
for i in {1..10}; do
  (( i % 2 == 0 )) && continue
  printf '%d ' "$i"
done; echo

echo "=== break: stop at the first match ==="
for word in apple banana cherry date; do
  if [[ $word == cherry ]]; then
    echo "found cherry — stopping"
    break
  fi
  echo "checked: $word"
done

echo "=== break N: escape nested loops ==="
for i in 1 2 3; do
  for j in a b c; do
    if [[ $i == 2 && $j == b ]]; then
      echo "breaking out of BOTH loops at $i$j"
      break 2
    fi
    echo "  $i$j"
  done
done

echo "=== continue N: skip to next OUTER iteration ==="
for i in 1 2 3; do
  for j in 1 2 3; do
    (( j == 2 )) && continue 2     # skip rest of inner AND outer body
    echo "pair $i-$j"
  done
done

