#!/usr/bin/env bash
# 22 — echo and printf (Bash)

echo "=== plain echo ==="
echo "Hello, world"

echo "=== echo -n: no trailing newline ==="
echo -n "no newline here"; echo " <- continued on same line"

echo "=== echo -e: interpret escapes (REQUIRED in Bash) ==="
echo -e "tab\there\nnewline here"

echo "=== printf is precise and portable ==="
printf '%s is %d years old\n' "Sam" 30
printf '%-10s|%5d\n' "apples" 3
printf '%-10s|%5d\n' "pears" 42
printf 'pi to 2 dp: %.2f\n' 3.14159

echo "=== printf reuses the format for extra args ==="
printf -- '- %s\n' alpha beta gamma

