#!/usr/bin/env bash
# 65 — Associative Arrays (Bash) — needs Bash 4+
set -uo pipefail

declare -A capital          # REQUIRED declaration
capital[France]=Paris
capital[Japan]=Tokyo
capital[Brazil]="Brasilia"

echo "=== look up by key ==="
echo "Capital of Japan: ${capital[Japan]}"

echo "=== all keys and values ==="
echo "keys:   ${!capital[@]}"
echo "values: ${capital[@]}"
echo "count:  ${#capital[@]}"

echo "=== iterate key -> value ==="
for country in "${!capital[@]}"; do
  echo "  $country => ${capital[$country]}"
done

echo "=== check if a key exists ==="
if [[ -v capital[France] ]]; then echo "France is known"; fi
[[ -v capital[Mars] ]] || echo "Mars is unknown"

echo "=== classic use: count word frequency ==="
declare -A freq
for w in apple banana apple cherry apple banana; do
  freq[$w]=$(( ${freq[$w]:-0} + 1 ))
done
for w in "${!freq[@]}"; do echo "  $w: ${freq[$w]}"; done

