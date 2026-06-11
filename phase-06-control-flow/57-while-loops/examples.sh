#!/usr/bin/env bash
# 57 — while Loops (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"
printf 'alpha\nbeta\ngamma\n' > data.txt

echo "=== counting while loop ==="
i=1
while (( i <= 5 )); do printf '%d ' "$i"; (( i++ )); done; echo

echo "=== read a file line by line (canonical idiom) ==="
n=0
while IFS= read -r line; do
  (( n++ ))
  echo "$n: $line"
done < data.txt
echo "total lines read: $n"

echo "=== Bash pipe-into-while subshell gotcha ==="
count=0
printf 'x\ny\nz\n' | while read -r _; do (( count++ )); done
echo "after pipe, count = $count  (0 in Bash — loop ran in a subshell)"

echo "=== fix with process substitution so count survives ==="
count=0
while read -r _; do (( count++ )); done < <(printf 'x\ny\nz\n')
echo "with < <(...), count = $count"

echo "=== while true + break ==="
k=0
while true; do
  (( k++ ))
  (( k >= 3 )) && break
done
echo "broke out at k=$k"

cd / && rm -rf "$base"

