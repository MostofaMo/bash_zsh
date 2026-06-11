#!/usr/bin/env bash
# 105 — Combining sed, awk & grep (Bash) — one dataset, three tools.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

cat > app.log <<'LOG'
2026-01-01 INFO  user=ada action=login
2026-01-01 ERROR user=bob action=login code=500
2026-01-02 INFO  user=ada action=logout
2026-01-02 ERROR user=cleo action=pay code=402
2026-01-02 WARN  user=ada action=pay code=200
LOG

echo "=== grep: just the ERROR lines ==="
grep -E '\bERROR\b' app.log

echo
echo "=== grep -c: how many errors? ==="
grep -cE '\bERROR\b' app.log

echo
echo "=== awk: extract the 'user=' value from each line ==="
awk '{for(i=1;i<=NF;i++) if($i ~ /^user=/){sub(/^user=/,"",$i); print $i}}' app.log | sort | uniq -c

echo
echo "=== sed: redact the numeric codes (code=NNN -> code=XXX) ==="
sed -E 's/code=[0-9]+/code=XXX/' app.log

echo
echo "=== pipeline: errors -> who caused them, counted ==="
grep ERROR app.log \
  | awk '{for(i=1;i<=NF;i++) if($i ~ /^user=/) print substr($i,6)}' \
  | sort | uniq -c | sort -nr

echo
echo "=== awk math: average HTTP code among lines that have one ==="
awk '
  match($0, /code=[0-9]+/) {
    n = substr($0, RSTART+5, RLENGTH-5); sum += n; cnt++
  }
  END { if (cnt) printf "avg code: %.1f over %d lines\n", sum/cnt, cnt }
' app.log

echo
echo "=== sed range: print only lines 2 through 3 ==="
sed -n '2,3p' app.log

cd / && rm -rf "$base"

