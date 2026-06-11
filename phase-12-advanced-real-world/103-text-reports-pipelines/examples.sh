#!/usr/bin/env bash
# 103 — Text Reports & Pipelines (Bash) — builds sample data, then reports on it.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

# A tiny fake access log: "IP STATUS PATH"
cat > access.log <<'LOG'
10.0.0.1 200 /home
10.0.0.2 404 /missing
10.0.0.1 200 /about
10.0.0.3 500 /api
10.0.0.1 404 /missing
10.0.0.2 200 /home
10.0.0.1 200 /home
LOG

echo "=== top IPs by request count ==="
awk '{print $1}' access.log | sort | uniq -c | sort -nr

echo
echo "=== count of each HTTP status ==="
awk '{print $2}' access.log | sort | uniq -c | sort -nr | column -t

echo
echo "=== most-requested paths (top 3) ==="
awk '{print $3}' access.log | sort | uniq -c | sort -nr | head -n 3

echo
echo "=== error rate with awk (status >= 400) ==="
awk '{total++; if ($2>=400) err++} END{printf "errors: %d/%d (%.1f%%)\n", err, total, 100*err/total}' access.log

echo
echo "=== a CSV aggregation: sum sales per region ==="
cat > sales.csv <<'CSV'
north,100
south,50
north,75
east,20
south,30
CSV
awk -F, '{sum[$1]+=$2} END{for (r in sum) printf "%-7s %d\n", r, sum[r]}' sales.csv | sort -k2 -nr

echo
echo "=== tee: write a summary to a file AND show it ==="
awk '{print $1}' access.log | sort -u | tee unique_ips.txt | sed 's/^/ip: /'
echo "(also saved to unique_ips.txt: $(wc -l < unique_ips.txt) lines)"

cd / && rm -rf "$base"

