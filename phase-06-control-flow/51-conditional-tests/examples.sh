#!/usr/bin/env bash
# 51 — Conditional Tests (Bash)
set -uo pipefail

echo "=== POSIX test with [ ] (note the spaces and quotes) ==="
x="yes"
if [ "$x" = "yes" ]; then echo "x equals yes"; fi

echo "=== [[ ]] is safer and more capable ==="
name="apple"
if [[ $name == a* ]]; then echo "$name starts with 'a' (glob match)"; fi

echo "=== combine conditions inside [[ ]] ==="
n=15
if [[ $n -gt 10 && $n -lt 20 ]]; then echo "$n is between 10 and 20"; fi

echo "=== empty-string checks ==="
s=""
[ -z "$s" ] && echo "s is empty"
s="hi"
[ -n "$s" ] && echo "s is non-empty: $s"

echo "=== why quote? unquoted empty var breaks plain [ ] ==="
empty=""
# [ $empty = x ]   # would error: 'unary operator expected'
[ "$empty" = x ] || echo "quoted test handled the empty value safely"

echo "=== test is just a command; \$? proves it ==="
[ 5 -gt 3 ]; echo "5 -gt 3 -> status $?"

