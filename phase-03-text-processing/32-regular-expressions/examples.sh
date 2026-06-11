#!/usr/bin/env bash
# 32 — Regular Expressions (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
cat > data.txt <<'TXT'
2026-06-09 login ok
not-a-date here
contact me at sam@example.com
ERROR code 42
just words 1234
TXT

echo "=== lines starting with an ISO date ==="
grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}' data.txt

echo "=== anything that looks like an email ==="
grep -Eo '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]+' data.txt

echo "=== alternation: error OR code ==="
grep -Ei '(error|code)' data.txt

echo "=== mask all numbers with sed -E ==="
sed -E 's/[0-9]+/#/g' data.txt

echo "=== Bash native regex with capture groups ==="
d="2026-06-09"
if [[ "$d" =~ ^([0-9]{4})-([0-9]{2})-([0-9]{2})$ ]]; then
  echo "year=${BASH_REMATCH[1]} month=${BASH_REMATCH[2]} day=${BASH_REMATCH[3]}"
fi

cd / && rm -rf "$base"

