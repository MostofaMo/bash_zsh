#!/usr/bin/env zsh
# 40 — Tilde and Brace Expansion (Zsh) — behaves like Bash for everyday use.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo "~ -> $(cd ~ && pwd)"
echo {red,green,blue}
echo {1..5}
echo {0..10..2}
echo file{1..3}.txt
mkdir -p project/{src,test,docs}; touch report.{md,txt}
find . | sort
cd / && rm -rf "$base"

