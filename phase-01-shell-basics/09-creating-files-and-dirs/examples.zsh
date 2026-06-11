#!/usr/bin/env zsh
# 09 — Creating Files and Directories (Zsh)
# touch/mkdir/redirection are identical. Brace expansion {1..3} also identical.
set -euo pipefail

base="$(mktemp -d)"; cd "$base"

touch a.txt b.txt
echo "created:"; ls

mkdir -p project/src/utils
find project -type d

# Brace expansion behaves the same as Bash:
mkdir -p site/{css,js,img}
touch site/page{1..3}.html
find site -type f

echo "content file:"
echo "hello world" > greeting.txt
cat greeting.txt

cd / && rm -rf "$base"

