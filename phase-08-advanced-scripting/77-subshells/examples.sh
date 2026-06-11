#!/usr/bin/env bash
# 77 — Subshells (Bash)
set -uo pipefail

echo "=== ( ) isolates changes ==="
x=1
start_dir="$(pwd)"
( x=99; cd /tmp; echo "  inside subshell: x=$x pwd=$(pwd)" )
echo "outside: x=$x pwd=$(pwd)  (unchanged!)"

echo "=== { } runs in the CURRENT shell (changes persist) ==="
y=1
{ y=99; }
echo "after { }: y=$y  (changed)"

echo "=== a pipe stage is a subshell in Bash ==="
count=0
seq 1 5 | { while read -r _; do (( count++ )); done; }
echo "after pipe: count=$count  (0 — the loop ran in a subshell)"

echo "=== PIDs reveal the subshell ==="
echo "parent BASHPID=$BASHPID"
( echo "child  BASHPID=$BASHPID (different)" )

echo "=== practical: build without leaving your directory ==="
( cd /tmp && echo "  building in $(pwd)" )
echo "still in: $(pwd)"

