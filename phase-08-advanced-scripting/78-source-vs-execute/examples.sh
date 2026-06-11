#!/usr/bin/env bash
# 78 — source vs Execute (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

# A small script that sets a variable and changes directory:
cat > setvars.sh <<'EOF'
MY_VAR="set by the script"
cd /tmp
echo "  (inside script) MY_VAR=$MY_VAR, pwd=$(pwd)"
EOF
chmod +x setvars.sh

echo "=== EXECUTE: runs in a new shell, changes are isolated ==="
start="$(pwd)"
bash ./setvars.sh
echo "after EXECUTE: MY_VAR='${MY_VAR:-unset}', pwd=$(pwd)  (unchanged)"

echo "=== SOURCE: runs in THIS shell, changes persist ==="
cd "$start"
source ./setvars.sh
echo "after SOURCE:  MY_VAR='${MY_VAR:-unset}', pwd=$(pwd)  (changed!)"
cd "$start"

echo "=== sourcing a function library ==="
cat > lib.sh <<'EOF'
greet() { echo "hello from a sourced function, $1"; }
EOF
source ./lib.sh
greet Ada            # the function is now available here

echo "=== use return (not exit) in a sourced file ==="
echo "   In a sourced file, 'exit' would close YOUR shell — use 'return' instead."

cd / && rm -rf "$base"

