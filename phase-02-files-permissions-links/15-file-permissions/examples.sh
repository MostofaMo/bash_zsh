#!/usr/bin/env bash
# 15 — File Permissions (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
echo 'echo hi' > script.sh
echo 'data' > notes.txt

echo "=== before ==="; ls -l script.sh notes.txt

echo "=== make script executable (symbolic) ==="
chmod +x script.sh
ls -l script.sh
./script.sh                       # now it runs

echo "=== numeric mode: 644 = rw-r--r-- ==="
chmod 644 notes.txt
ls -l notes.txt

echo "=== owner-only secret: 600 ==="
chmod 600 notes.txt
ls -l notes.txt

echo "=== remove a permission symbolically (drop others' read) ==="
chmod o-r script.sh
ls -l script.sh

cd / && rm -rf "$base"

