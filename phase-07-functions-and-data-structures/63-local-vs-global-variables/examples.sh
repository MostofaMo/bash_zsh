#!/usr/bin/env bash
# 63 — Local vs Global Variables (Bash)
set -uo pipefail

echo "=== global by default: a function can clobber the caller ==="
name="GLOBAL"
clobber() { name="changed by function"; }
clobber
echo "after clobber, name = $name   (the global was overwritten!)"

echo "=== local protects the global ==="
name="GLOBAL"
safe() { local name="local value"; echo "  inside safe(): $name"; }
safe
echo "after safe, name = $name      (global untouched)"

echo "=== always localize loop counters/temporaries ==="
total() {
  local sum=0 n              # local!
  for n in "$@"; do (( sum += n )); done
  echo "$sum"
}
sum="DO-NOT-TOUCH"
echo "total 1..4 = $(total 1 2 3 4)"
echo "outer sum still = $sum"

echo "=== dynamic scope: callee can SEE caller's local ==="
outer() { local secret="visible to inner"; inner; }
inner() { echo "  inner sees: ${secret:-<not set>}"; }
outer

