#!/usr/bin/env zsh
# 91 — Disk & Mount (Zsh) — read-only; same tools.
set -uo pipefail

lsblk 2>/dev/null | head -n 8 || echo "(no lsblk)"
df -h 2>/dev/null | head -n 5
df -h . 2>/dev/null | awk 'NR==2{print "here:", $1, "->", $NF}'
[[ -r /etc/fstab ]] && grep -vE '^\s*(#|$)' /etc/fstab | head -n 4
echo "(mount/umount need root — not run here)"

