#!/usr/bin/env bash
# 40 — Tilde and Brace Expansion (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== tilde = your home ==="
echo "~ expands to: $(cd ~ && pwd)"
echo "~ in a path:  ~/Documents -> see how it prints unquoted:" ~/Documents

echo "=== list braces ==="
echo {red,green,blue}

echo "=== range braces ==="
echo {1..5}
echo {a..e}
echo {0..10..2}             # step of 2

echo "=== zero-padded range ==="
echo {01..05}

echo "=== combine with text ==="
echo file{1..3}.txt
echo report.{md,pdf,txt}

echo "=== practical: build a directory tree ==="
mkdir -p project/{src,test,docs}
touch project/src/main.{c,h}
find project | sort

echo "=== nested braces ==="
echo {a,b}{1,2}

cd / && rm -rf "$base"

