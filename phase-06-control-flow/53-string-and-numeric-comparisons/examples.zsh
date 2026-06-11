#!/usr/bin/env zsh
# 53 — String and Numeric Comparisons (Zsh) — same operators as Bash.
set -uo pipefail

a=10 b=9
[ "$a" -gt "$b" ] && echo "numeric $a>$b correct"
[[ "$a" > "$b" ]] && echo "lexical compares chars" || echo "lexically 10<9"

s="hello"
[ "$s" = "hello" ] && echo "string equal"
[[ $s == h* ]] && echo "glob match"
(( a > b )) && echo "arith: a>b"

