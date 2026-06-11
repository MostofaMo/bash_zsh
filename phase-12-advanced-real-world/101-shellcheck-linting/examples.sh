#!/usr/bin/env bash
# 101 — ShellCheck & Linting (Bash) — demonstrates findings; works even if shellcheck is absent.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

# A deliberately buggy script for the linter to critique:
cat > bad.sh <<'BAD'
#!/usr/bin/env bash
file=$1
echo Removing $file
cp $file $file.bak
[ $count == 0 ] && echo none
BAD

echo "=== the buggy script ==="
cat bad.sh

echo
if command -v shellcheck >/dev/null 2>&1; then
  echo "=== shellcheck output ==="
  shellcheck bad.sh || true   # non-zero exit is expected; don't abort
else
  echo "shellcheck not installed. It would flag, among others:"
  echo "  SC2086: \$file unquoted -> word-splitting/globbing risk"
  echo "  SC2034 / SC2154: \$count used but never assigned"
  echo "  Prefer: cp \"\$file\" \"\$file.bak\"  and  [ \"\$count\" -eq 0 ]"
fi

echo
echo "=== the fixed version ==="
cat <<'GOOD'
#!/usr/bin/env bash
set -euo pipefail
file="$1"
count="${2:-0}"
echo "Removing $file"
cp -- "$file" "$file.bak"
[ "$count" -eq 0 ] && echo none
GOOD

cd / && rm -rf "$base"

