#!/usr/bin/env bash
# 07 — Filesystem Hierarchy (Bash)

echo "=== Top of the filesystem (/) ==="
ls /

echo
echo "=== Your home directory is: $HOME ==="
ls -a "$HOME" | head -n 10

echo
echo "=== System config lives in /etc (first 10) ==="
ls /etc | head -n 10

echo
echo "=== Programs live in /usr/bin (count) ==="
echo "There are about $(ls /usr/bin | wc -l) programs in /usr/bin"

echo
echo "=== Temporary scratch space: /tmp ==="
ls -d /tmp && echo "/tmp is wiped on reboot — safe for throwaway files."

