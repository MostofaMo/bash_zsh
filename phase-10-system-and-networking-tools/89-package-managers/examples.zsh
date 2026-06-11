#!/usr/bin/env zsh
# 89 — Package Managers (Zsh) — detection only; same logic as Bash.
set -uo pipefail

pm=""
for c in apt dnf yum pacman zypper apk brew; do
  command -v $c >/dev/null 2>&1 && { pm=$c; break; }
done
echo "package manager: ${pm:-none}"
case $pm in
  apt)    print "install: sudo apt install -y <pkg>" ;;
  pacman) print "install: sudo pacman -S <pkg>" ;;
  dnf|yum)print "install: sudo $pm install -y <pkg>" ;;
  *)      print "(adjust for your system)" ;;
esac

