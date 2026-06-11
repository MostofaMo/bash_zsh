#!/usr/bin/env bash
# 09 — Creating Files and Directories (Bash)
set -euo pipefail

base="$(mktemp -d)"; cd "$base"

echo "=== touch: create empty files ==="
touch a.txt b.txt
ls -l a.txt b.txt

echo "=== mkdir: one directory ==="
mkdir project
ls -d project

echo "=== mkdir -p: nested path in one command ==="
mkdir -p project/src/utils
find project -type d

echo "=== brace expansion: many at once ==="
mkdir -p site/{css,js,img}
touch site/page{1..3}.html
find site

echo "=== redirection creates a file with content ==="
echo "hello world" > greeting.txt
cat greeting.txt

echo "=== > on its own makes an empty file ==="
> empty.log
ls -l empty.log

cd / && rm -rf "$base"

