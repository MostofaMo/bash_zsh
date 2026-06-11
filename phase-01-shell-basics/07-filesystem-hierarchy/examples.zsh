#!/usr/bin/env zsh
# 07 — Filesystem Hierarchy (Zsh)
# The filesystem is an OS feature, so EVERYTHING here is identical to Bash.

echo "=== Top of the filesystem (/) ==="
ls /

echo "\n=== Your home directory is: $HOME ==="
ls -a "$HOME" | head -n 10

echo "\n=== System config lives in /etc ==="
ls /etc | head -n 10

echo "\n=== Programs in /usr/bin: about $(ls /usr/bin | wc -l) ==="
echo "\n=== Scratch space: /tmp ==="
ls -d /tmp

