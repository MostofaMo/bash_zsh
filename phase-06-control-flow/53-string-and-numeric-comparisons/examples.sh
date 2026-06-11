#!/usr/bin/env bash
# 53 — String and Numeric Comparisons (Bash)
set -uo pipefail

echo "=== the classic trap ==="
a=10; b=9
if [ "$a" -gt "$b" ]; then echo "numeric: $a > $b  (correct)"; fi
if [[ "$a" > "$b" ]]; then echo "string:  $a > $b  (TRUE? lexical compares '1' vs '9')"
else echo "string:  $a > $b is FALSE lexically ('1' < '9')"; fi

echo "=== numeric operators ==="
for pair in "5 5" "3 7" "9 2"; do
  set -- $pair
  if   [ "$1" -eq "$2" ]; then echo "$1 == $2"
  elif [ "$1" -lt "$2" ]; then echo "$1 < $2"
  else                        echo "$1 > $2"; fi
done

echo "=== string operators ==="
s="hello"
[ "$s" = "hello" ] && echo "exact string match"
[[ $s == h* ]]     && echo "glob match (starts with h)"
[ -z "$s" ] && echo "empty" || echo "non-empty"

echo "=== lexical ordering with [[ ]] ==="
[[ "apple" < "banana" ]] && echo "apple sorts before banana"

echo "=== arithmetic comparison with (( )) ==="
x=42
(( x >= 40 )) && echo "x is at least 40"

