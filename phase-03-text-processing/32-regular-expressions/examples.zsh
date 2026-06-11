#!/usr/bin/env zsh
# 32 — Regular Expressions (Zsh)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
printf '2026-06-09 ok\nsam@example.com\nERROR 42\n' > data.txt

grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}' data.txt
grep -Eo '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+' data.txt

# DIFFERENCE: Zsh stores regex captures in $match (array) and $MATCH, not BASH_REMATCH:
d="2026-06-09"
if [[ "$d" =~ '^([0-9]{4})-([0-9]{2})-([0-9]{2})$' ]]; then
  echo "year=$match[1] month=$match[2] day=$match[3]"
fi
cd / && rm -rf "$base"

