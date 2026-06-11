#!/usr/bin/env bash
# 86 — System Info (Bash)
set -uo pipefail

echo "=== kernel / arch (uname) ==="
uname -s; uname -m; uname -r

echo "=== OS name from /etc/os-release ==="
if [[ -r /etc/os-release ]]; then
  # Source it in a subshell so its vars don't leak into ours.
  ( . /etc/os-release; echo "OS: ${PRETTY_NAME:-$NAME}" )
else
  echo "(no /etc/os-release on this system)"
fi

echo "=== hostname ==="
hostname 2>/dev/null || cat /etc/hostname 2>/dev/null || echo unknown

echo "=== uptime + load ==="
uptime

echo "=== CPU cores (nproc) ==="
nproc 2>/dev/null || grep -c ^processor /proc/cpuinfo

echo "=== memory (free -h) ==="
free -h 2>/dev/null || echo "(free not available)"

echo "=== current date, formatted ==="
date "+%Y-%m-%d %H:%M:%S"

echo "=== shell's own idea of the OS ==="
echo "OSTYPE=$OSTYPE  MACHTYPE=$MACHTYPE"

