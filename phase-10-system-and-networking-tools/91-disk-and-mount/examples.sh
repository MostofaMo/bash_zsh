#!/usr/bin/env bash
# 91 — Disk & Mount (Bash) — read-only inspection; mounts nothing.
set -uo pipefail

echo "=== block devices (lsblk) ==="
lsblk 2>/dev/null | head -n 12 || echo "(lsblk unavailable)"

echo "=== free space per filesystem (df -h) ==="
df -h 2>/dev/null | head -n 8 || echo "(df unavailable)"

echo "=== inode usage (df -i) ==="
df -i 2>/dev/null | head -n 5 || echo "(df -i unavailable)"

echo "=== where is the current directory mounted? ==="
df -h . 2>/dev/null | awk 'NR==2{print "device:", $1, " mountpoint:", $NF}' \
  || echo "(unknown)"

echo "=== currently mounted filesystems (first few) ==="
if command -v findmnt >/dev/null 2>&1; then
  findmnt -t ext4,xfs,btrfs,vfat,tmpfs 2>/dev/null | head -n 8 || findmnt | head -n 8
else
  mount 2>/dev/null | head -n 8
fi

echo "=== /etc/fstab (read-only peek) ==="
if [[ -r /etc/fstab ]]; then
  grep -vE '^\s*#' /etc/fstab | grep -vE '^\s*$' | head -n 6
else
  echo "(no /etc/fstab readable)"
fi

echo
echo "NOTE: mount/umount and editing fstab require root and are not done here:"
echo "  sudo mount /dev/sdb1 /mnt   ;   sudo umount /mnt"

