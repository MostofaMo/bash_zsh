#!/usr/bin/env bash
# 17 — Special Permissions (Bash)
set -euo pipefail

echo "=== Real-world examples on your system ==="
echo "passwd is setuid root (note the 's'):"
ls -l /usr/bin/passwd 2>/dev/null || echo "(passwd not found in /usr/bin)"
echo
echo "/tmp is sticky (note the trailing 't'):"
ls -ld /tmp

base="$(mktemp -d)"; cd "$base"
mkdir shared

echo
echo "=== setgid on a directory: files inherit the dir's group ==="
chmod 2775 shared
ls -ld shared            # note the 's' in the group field

echo "=== sticky bit on a shared dir ==="
chmod 1777 shared
ls -ld shared            # note the trailing 't'

echo "=== numeric recap ==="
cat <<'N'
  4xxx = setuid    2xxx = setgid    1xxx = sticky
  chmod 4755 prog  chmod 2775 dir   chmod 1777 dir
N

cd / && rm -rf "$base"

