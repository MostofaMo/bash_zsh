#!/usr/bin/env bash
# 89 — Package Managers (Bash) — detection only; installs nothing.
set -uo pipefail

echo "=== detect this system's package manager ==="
pm=""
for candidate in apt dnf yum pacman zypper apk brew; do
  if command -v "$candidate" >/dev/null 2>&1; then pm="$candidate"; break; fi
done
echo "detected: ${pm:-none found}"

echo "=== the right install command for it ==="
case "$pm" in
  apt)    echo "sudo apt update && sudo apt install -y <pkg>" ;;
  dnf|yum)echo "sudo $pm install -y <pkg>" ;;
  pacman) echo "sudo pacman -S --noconfirm <pkg>" ;;
  zypper) echo "sudo zypper install -y <pkg>" ;;
  apk)    echo "sudo apk add <pkg>" ;;
  brew)   echo "brew install <pkg>" ;;
  *)      echo "(no known package manager detected)" ;;
esac

echo "=== query: is 'bash' installed? (read-only) ==="
case "$pm" in
  apt)    dpkg -s bash >/dev/null 2>&1 && echo "bash: installed" || echo "bash: not via dpkg" ;;
  dnf|yum)rpm -q bash 2>/dev/null || echo "bash: not via rpm" ;;
  pacman) pacman -Q bash 2>/dev/null || echo "bash: not via pacman" ;;
  *)      command -v bash >/dev/null && echo "bash binary present at: $(command -v bash)" ;;
esac

echo
echo "NOTE: actual installs need root and are not performed by this script."

