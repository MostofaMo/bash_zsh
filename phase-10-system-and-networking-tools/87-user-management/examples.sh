#!/usr/bin/env bash
# 87 — User Management (Bash) — READ-ONLY; no accounts are changed.
set -uo pipefail

echo "=== who am I? ==="
whoami

echo "=== my id (uid/gid/groups) ==="
id

echo "=== my groups ==="
groups

echo "=== my passwd entry (getent is portable) ==="
getent passwd "$USER" 2>/dev/null || grep "^$USER:" /etc/passwd 2>/dev/null || echo "(not found)"

echo "=== my login shell, parsed from passwd ==="
getent passwd "$USER" 2>/dev/null | awk -F: '{print "shell:", $7}' \
  || echo "shell: $SHELL"

echo "=== how many human-ish accounts (UID >= 1000)? ==="
getent passwd 2>/dev/null | awk -F: '$3>=1000 && $3<65534 {c++} END{print c+0}'

echo
echo "NOTE: creating/modifying users needs root and is NOT done here. Examples:"
echo "  sudo useradd -m alice"
echo "  sudo usermod -aG wheel alice"
echo "  sudo userdel -r alice"

