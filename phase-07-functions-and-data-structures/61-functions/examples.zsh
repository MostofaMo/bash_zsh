#!/usr/bin/env zsh
# 61 — Functions (Zsh) — same forms as Bash.
set -uo pipefail

greet() { echo "Hello, ${1:-world}!" }
greet Grace
greet

add() { echo $(( $1 + $2 )) }
echo "sum = $(add 2 5)"

# 'function' keyword form (works in both shells):
function shout { echo "$1!!!" }
shout hi

