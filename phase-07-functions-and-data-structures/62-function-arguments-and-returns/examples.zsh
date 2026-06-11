#!/usr/bin/env zsh
# 62 — Function Arguments and Returns (Zsh) — identical arg/return model.
set -uo pipefail

describe() { echo "$# args; first=$1"; }
describe a b c

is_positive() { (( $1 > 0 )) }
is_positive 5 && echo "positive"

max() { (( $1 > $2 )) && echo $1 || echo $2 }
echo "max=$(max 3 9)"

validate() { [[ "$1" =~ ^[0-9]+$ ]] && return 0 || return 1 }
validate 42 && echo "valid number"

