#!/usr/bin/env bash
# 66 — Array Operations (Bash)
set -uo pipefail

arr=(alpha beta gamma delta epsilon)

echo "=== length ==="
echo "count: ${#arr[@]}"

echo "=== slice: 2 starting at offset 1 ==="
echo "${arr[@]:1:2}"        # beta gamma

echo "=== append / prepend ==="
arr+=(zeta)
arr=(START "${arr[@]}")
echo "now: ${arr[@]}"

echo "=== remove an element (leaves a gap), then re-pack ==="
unset 'arr[0]'
echo "after unset[0]: ${arr[@]}"
arr=("${arr[@]}")           # re-index contiguously
echo "re-packed:      ${arr[@]}"

echo "=== join with a delimiter ==="
( IFS=,; echo "joined: ${arr[*]}" )

echo "=== split a string into an array ==="
csv="red,green,blue"
IFS=, read -ra colors <<< "$csv"
echo "split count: ${#colors[@]}, second: ${colors[1]}"

echo "=== search for a value ==="
contains() { local x="$1"; shift; for e in "$@"; do [[ $e == "$x" ]] && return 0; done; return 1; }
contains beta "${arr[@]}" && echo "found beta" || echo "no beta"

