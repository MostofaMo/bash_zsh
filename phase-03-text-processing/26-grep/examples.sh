#!/usr/bin/env bash
# 26 — grep (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
cat > app.log <<'LOG'
2026-06-01 INFO  started service
2026-06-01 ERROR disk almost full
2026-06-02 info  user login
2026-06-02 WARN  retry attempt 3
2026-06-02 ERROR connection refused
# this is a comment
LOG

echo "=== lines containing ERROR ==="
grep ERROR app.log

echo "=== case-insensitive 'info' ==="
grep -i info app.log

echo "=== with line numbers ==="
grep -n ERROR app.log

echo "=== invert: drop comment lines ==="
grep -v '^#' app.log

echo "=== count ERROR lines ==="
grep -c ERROR app.log

echo "=== extract just the dates (regex) ==="
grep -Eo '^[0-9]{4}-[0-9]{2}-[0-9]{2}' app.log

echo "=== recursive search for a word in a tree ==="
mkdir -p src; echo "TODO fix this" > src/a.txt
grep -rn TODO src/

cd / && rm -rf "$base"

