#!/usr/bin/env bash
# 46 — Reading User Input (Bash)
# This script feeds input automatically so it runs non-interactively, but the
# commented forms show how you'd use it live.
set -uo pipefail

echo "=== read a value (here we pipe input in for the demo) ==="
echo "Ada" | { read -r name; echo "Hello, $name"; }

echo "=== prompt form (interactive): read -rp ==="
echo '   read -rp "Your name: " name'

echo "=== silent read for passwords (interactive) ==="
echo '   read -rsp "Password: " pw; echo'

echo "=== read with a default if empty ==="
printf '\n' | { read -rp "City [Berlin]: " city; echo "City = ${city:-Berlin}"; }

echo "=== read a file line by line (the robust idiom) ==="
base="$(mktemp -d)"; printf 'alpha\nbeta\ngamma\n' > "$base/list.txt"
while IFS= read -r line; do
  echo "line: $line"
done < "$base/list.txt"
rm -rf "$base"

echo "=== read multiple fields at once ==="
echo "Sam 30 Berlin" | { read -r who age place; echo "$who is $age, in $place"; }

