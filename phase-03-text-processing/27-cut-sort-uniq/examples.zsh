#!/usr/bin/env zsh
# 27 — cut, sort, uniq (Zsh) — identical external tools.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
printf 'Sam,30,Berlin\nLee,25,Berlin\nAna,41,Paris\nBo,30,Paris\n' > people.csv

cut -d',' -f1 people.csv
echo "--- per city ---"
cut -d',' -f3 people.csv | sort | uniq -c
echo "--- by age numeric ---"
sort -t',' -k2 -n people.csv
cd / && rm -rf "$base"

