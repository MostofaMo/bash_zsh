#!/usr/bin/env zsh
# 17 — Special Permissions (Zsh) — identical to Bash; OS-level feature.
set -euo pipefail
echo "passwd (setuid):"; ls -l /usr/bin/passwd 2>/dev/null
echo "/tmp (sticky):";   ls -ld /tmp

base="$(mktemp -d)"; cd "$base"; mkdir shared
chmod 2775 shared; ls -ld shared   # setgid 's'
chmod 1777 shared; ls -ld shared   # sticky 't'
cd / && rm -rf "$base"

