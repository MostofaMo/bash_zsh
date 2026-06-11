#!/usr/bin/env bash
# 72 — Process Substitution (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

printf 'apple\nbanana\ncherry\n' > a.txt
printf 'apple\nblueberry\ncherry\n' > b.txt

echo "=== diff two command outputs with no temp files ==="
diff <(sort a.txt) <(sort b.txt) || true

echo "=== compare directory listings ==="
mkdir d1 d2; touch d1/x d1/y d2/y d2/z
echo "files only in d1 vs d2:"
comm -3 <(ls d1) <(ls d2)

echo "=== the var-safe while loop (no subshell) ==="
count=0
while IFS= read -r _; do (( count++ )); done < <(printf 'l1\nl2\nl3\n')
echo "counted $count lines, and count survived (Bash subshell avoided)"

echo "=== >(...) : send output into a command ==="
echo "hello compression" | tee >(wc -c > bytes.txt) >/dev/null
echo "bytes written: $(cat bytes.txt)"

cd / && rm -rf "$base"

