#!/usr/bin/env bash
# 04 — Command Structure (Bash)
set -euo pipefail

# Make a tiny sandbox so the examples are safe and repeatable.
sandbox="$(mktemp -d)"
cd "$sandbox"
printf 'banana\napple\ncherry\n' > fruits.txt

echo "1) command only:"
ls

echo "2) command + option (-l = long listing):"
ls -l

echo "3) command + argument:"
cat fruits.txt

echo "4) command + option + argument (sort, reversed):"
sort -r fruits.txt

echo "5) long option does the same as -r:"
sort --reverse fruits.txt

echo "6) bundled short options (-la = -l -a):"
ls -la

cd / && rm -rf "$sandbox"   # clean up

