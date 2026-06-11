#!/usr/bin/env zsh
# 72 — Process Substitution (Zsh)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"
printf 'a\nb\nc\n' > x.txt; printf 'a\nB\nc\n' > y.txt

echo "=== <(...) works like Bash ==="
diff <(sort x.txt) <(sort y.txt) || true

# DIFFERENCE: Zsh's =(...) makes a REAL temp file (good for tools that re-open it):
echo "=== Zsh-only =(...) uses a real temp file ==="
wc -l =(printf 'one\ntwo\n')

cd / && rm -rf "$base"

