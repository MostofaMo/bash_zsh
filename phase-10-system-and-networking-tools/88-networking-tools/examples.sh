#!/usr/bin/env bash
# 88 — Networking Tools (Bash) — all read-only diagnostics; no network needed to pass.
set -uo pipefail

echo "=== local interfaces & addresses ==="
ip addr show 2>/dev/null | awk '/^[0-9]+:/{iface=$2} /inet /{print iface, $2}' \
  || ifconfig 2>/dev/null | head -n 20 \
  || echo "(no ip/ifconfig available)"

echo "=== routing table (default gateway) ==="
ip route 2>/dev/null | head -n 5 || echo "(no ip route)"

echo "=== listening sockets (ss) ==="
ss -tuln 2>/dev/null | head -n 8 || netstat -tuln 2>/dev/null | head -n 8 || echo "(no ss/netstat)"

echo "=== loopback reachability (always local) ==="
if ping -c 1 -W 1 127.0.0.1 >/dev/null 2>&1; then
  echo "127.0.0.1 is reachable"
else
  echo "(ping unavailable or blocked — that's OK)"
fi

echo "=== which transfer tools are installed? ==="
for t in curl wget dig host nc; do
  if command -v "$t" >/dev/null 2>&1; then echo "  have: $t"; fi
done

echo
echo "NOTE: external fetches (need internet), e.g.:"
echo "  curl -s https://example.com | head"
echo "  dig +short example.com"

