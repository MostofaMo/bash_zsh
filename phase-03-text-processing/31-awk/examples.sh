#!/usr/bin/env bash
# 31 — awk (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
cat > sales.csv <<'CSV'
region,item,amount
north,apple,120
south,apple,80
north,pear,200
south,pear,60
CSV

echo "=== print one column ==="
awk -F',' '{ print $1 }' sales.csv

echo "=== print two columns nicely ==="
awk -F',' 'NR>1 { printf "%-6s %5s\n", $1, $3 }' sales.csv

echo "=== filter: amounts over 100 ==="
awk -F',' 'NR>1 && $3 > 100 { print $2, $3 }' sales.csv

echo "=== total amount (BEGIN/END blocks) ==="
awk -F',' 'NR>1 { sum += $3 } END { print "TOTAL:", sum }' sales.csv

echo "=== sum per region (associative array) ==="
awk -F',' 'NR>1 { tot[$1] += $3 } END { for (r in tot) print r, tot[r] }' sales.csv

echo "=== number of fields and lines ==="
awk -F',' 'END { print "rows:", NR, "cols:", NF }' sales.csv

cd / && rm -rf "$base"

