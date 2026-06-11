#!/usr/bin/env bash
# 61 — Functions (Bash)
set -uo pipefail

# Simplest function:
say_hi() {
  echo "Hi there!"
}

# Function that uses an argument:
greet() {
  echo "Hello, ${1:-stranger}!"
}

# Function whose printed output we capture:
add() {
  echo $(( $1 + $2 ))
}

echo "=== call a function like a command ==="
say_hi
greet Ada
greet            # uses the default

echo "=== capture a function's output ==="
total=$(add 10 32)
echo "10 + 32 = $total"

echo "=== functions can call other functions ==="
banner() { echo "==== $* ===="; }
report() { banner "REPORT"; echo "all systems nominal"; }
report

echo "=== the 'function' keyword form also works in Bash ==="
function shout {
  echo "${1}!!!"
}
shout hey

