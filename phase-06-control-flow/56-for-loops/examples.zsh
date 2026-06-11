#!/usr/bin/env zsh
# 56 — for Loops (Zsh) — same forms as Bash.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"; touch a.txt b.txt

for c in red green blue; do echo "$c"; done
for f in *.txt; do echo "file: $f"; done
for i in {1..5}; do printf '%d ' $i; done; echo
for (( i=3; i>=1; i-- )); do echo "count $i"; done

# DIFFERENCE: empty glob aborts in Zsh unless NULL_GLOB:
setopt null_glob
for f in *.none; do echo nope; done
echo "(NULL_GLOB lets the empty glob skip)"
cd / && rm -rf "$base"

