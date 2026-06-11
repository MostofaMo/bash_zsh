#!/usr/bin/env bash
# 27 — cut, sort, uniq (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
cat > people.csv <<'CSV'
name,age,city
Sam,30,Berlin
Lee,25,Berlin
Ana,41,Paris
Bo,30,Paris
CSV

echo "=== cut: just the name column ==="
cut -d',' -f1 people.csv

echo "=== cut: name and city (fields 1 and 3) ==="
cut -d',' -f1,3 people.csv

echo "=== sort by age numerically (skip header) ==="
tail -n +2 people.csv | sort -t',' -k2 -n

echo "=== count people per city ==="
tail -n +2 people.csv | cut -d',' -f3 | sort | uniq -c

echo "=== first 3 characters of each line ==="
cut -c1-3 people.csv

echo "=== unique cities (sort -u) ==="
tail -n +2 people.csv | cut -d',' -f3 | sort -u

cd / && rm -rf "$base"

