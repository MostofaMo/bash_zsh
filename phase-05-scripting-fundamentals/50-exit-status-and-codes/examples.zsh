#!/usr/bin/env zsh
# 50 — Exit Status and Codes (Zsh) — identical semantics as Bash.
set -uo pipefail

true;  echo "true  -> $?"
false; echo "false -> $?"

ls /etc >/dev/null 2>&1; echo "ls status: $?"
grep -q root /etc/passwd && echo "found root"

is_even() { (( $1 % 2 == 0 )) }
is_even 4 && echo "4 even"

# Zsh's per-stage statuses live in $pipestatus (Bash uses $PIPESTATUS):
false | true | false
echo "pipestatus: $pipestatus"
exit 0

