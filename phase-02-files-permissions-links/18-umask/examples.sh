#!/usr/bin/env bash
# 18 — umask (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== current umask ==="
umask
umask -S

echo "=== with umask 022: files->644, dirs->755 ==="
umask 022
touch f1; mkdir d1
ls -l f1; ls -ld d1

echo "=== with umask 077: private files->600, dirs->700 ==="
umask 077
touch f2; mkdir d2
ls -l f2; ls -ld d2

echo "=== the math: base 666 - umask 022 = 644 (files) ==="
echo "                base 777 - umask 022 = 755 (dirs)"

cd / && rm -rf "$base"

