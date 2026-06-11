#!/usr/bin/env zsh
# 22 — echo and printf (Zsh)

echo "=== plain echo ==="
echo "Hello, world"

# DIFFERENCE: Zsh's echo interprets \t \n by DEFAULT (no -e needed):
echo "=== Zsh echo interprets escapes automatically ==="
echo "tab\there\nnewline here"     # works WITHOUT -e in Zsh

echo "=== printf behaves identically to Bash (use it for portability) ==="
printf '%s is %d years old\n' "Sam" 30
printf '%-10s|%5d\n' "apples" 3
printf '%.2f\n' 3.14159
printf -- '- %s\n' alpha beta gamma

