#!/usr/bin/env bash
# 21 — Compression and Archives (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
mkdir project; printf 'one\n' > project/a.txt; printf 'two\n' > project/b.txt

echo "=== create a .tar.gz ==="
tar -czf project.tar.gz project/
ls -lh project.tar.gz

echo "=== list contents (table of contents) ==="
tar -tzf project.tar.gz

echo "=== extract into a fresh folder ==="
mkdir restored
tar -xzf project.tar.gz -C restored
find restored

echo "=== xz: stronger compression ==="
tar -cJf project.tar.xz project/
ls -lh project.tar.*

echo "=== gzip a single file ==="
cp project/a.txt solo.txt
gzip solo.txt && ls solo.txt.gz
gunzip solo.txt.gz && cat solo.txt

if command -v zip >/dev/null; then
  echo "=== zip/unzip (cross-platform) ==="
  zip -rq site.zip project/
  unzip -q site.zip -d unzipped && find unzipped
fi

cd / && rm -rf "$base"

