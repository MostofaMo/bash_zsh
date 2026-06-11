#!/usr/bin/env bash
# 16 — Ownership (Bash)
# Changing ownership normally needs root, so this script DEMONSTRATES with read-only
# inspection plus the exact commands you'd run with sudo.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"; echo data > file.txt

echo "=== Who am I? ==="
id
echo "My groups: $(groups)"

echo "=== Current owner:group of the file ==="
ls -l file.txt
stat -c '%U:%G  %n' file.txt   # explicit owner:group

echo "=== Commands you'd run to change ownership (need sudo) ==="
cat <<'CMDS'
  sudo chown someuser file.txt          # change owner
  sudo chown someuser:somegroup file    # owner + group
  sudo chgrp somegroup file.txt         # group only
  sudo chown -R me:me project/          # recurse a whole tree
CMDS

cd / && rm -rf "$base"

