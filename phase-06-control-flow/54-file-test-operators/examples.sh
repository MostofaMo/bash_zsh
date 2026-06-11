#!/usr/bin/env bash
# 54 — File Test Operators (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo "content" > file.txt
> empty.txt
mkdir folder
ln -s file.txt link.txt
echo 'echo hi' > script.sh; chmod +x script.sh

check() {
  local p="$1"
  printf '%-12s : ' "$p"
  [ -e "$p" ] || { echo "does not exist"; return; }
  [ -f "$p" ] && printf 'file '
  [ -d "$p" ] && printf 'dir '
  [ -L "$p" ] && printf 'symlink '
  [ -x "$p" ] && printf 'executable '
  [ -s "$p" ] && printf 'non-empty '
  [ -r "$p" ] && printf 'readable '
  echo
}

echo "=== inspect several things ==="
for p in file.txt empty.txt folder link.txt script.sh nope; do check "$p"; done

echo "=== newer-than comparison ==="
sleep 0.05; touch newer.txt
[ newer.txt -nt file.txt ] && echo "newer.txt is newer than file.txt"

echo "=== practical guard before reading ==="
f=file.txt
if [ -f "$f" ] && [ -r "$f" ]; then echo "safe to read $f"; fi

cd / && rm -rf "$base"

