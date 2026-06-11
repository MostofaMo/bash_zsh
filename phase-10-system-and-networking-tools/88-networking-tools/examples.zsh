#!/usr/bin/env zsh
# 88 — Networking Tools (Zsh) — identical external tools.
set -uo pipefail

ip addr show 2>/dev/null | awk '/inet /{print $2}' | head -n 5 || echo "(no ip)"
ip route 2>/dev/null | head -n 3
ss -tuln 2>/dev/null | head -n 5 || echo "(no ss)"
ping -c 1 -W 1 127.0.0.1 >/dev/null 2>&1 && echo "loopback ok"
for t in curl wget dig; do command -v $t >/dev/null && echo "have: $t"; done

