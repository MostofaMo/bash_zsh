#!/usr/bin/env zsh
# 21 — Compression and Archives (Zsh) — identical external tools.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
mkdir project; echo one > project/a.txt; echo two > project/b.txt

tar -czf project.tar.gz project/
echo "contents:"; tar -tzf project.tar.gz
mkdir restored && tar -xzf project.tar.gz -C restored
find restored

tar -cJf project.tar.xz project/   # xz
ls -lh project.tar.*
cd / && rm -rf "$base"

