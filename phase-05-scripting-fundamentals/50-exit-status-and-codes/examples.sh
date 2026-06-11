#!/usr/bin/env bash
# 50 — Exit Status and Codes (Bash)
set -uo pipefail

echo "=== success returns 0 ==="
true; echo "true -> \$? = $?"

echo "=== failure returns non-zero ==="
false; echo "false -> \$? = $?"

echo "=== capture and act on \$? ==="
ls /etc >/dev/null 2>&1
status=$?
echo "ls /etc status: $status"
if [ "$status" -eq 0 ]; then echo "  (it worked)"; fi

echo "=== using exit status directly in if ==="
if grep -q root /etc/passwd; then echo "root is in passwd"; fi

echo "=== command-not-found gives 127 ==="
nosuchcmd 2>/dev/null; echo "missing command -> \$? = $?"

echo "=== a function returning a status ==="
is_even() { (( $1 % 2 == 0 )); }     # implicit return = last command's status
is_even 4 && echo "4 is even"
is_even 5 || echo "5 is odd"

echo "=== pipefail catches a mid-pipeline failure ==="
set -o pipefail
false | cat; echo "pipeline status with pipefail: $?"

echo "(this script ends with: exit 0)"
exit 0

