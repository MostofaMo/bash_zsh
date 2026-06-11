#!/usr/bin/env zsh
# 87 — User Management (Zsh) — read-only; same tools.
# Zsh sets both $USER and $USERNAME.
set -uo pipefail

echo "user: ${USERNAME:-$USER}"
id
groups
getent passwd "$USER" 2>/dev/null | awk -F: '{print "shell:", $7}' || echo "shell: $SHELL"
echo "(useradd/usermod/userdel require root — not run here)"

