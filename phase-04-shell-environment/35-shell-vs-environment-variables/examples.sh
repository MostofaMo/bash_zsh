#!/usr/bin/env bash
# 35 — Shell vs Environment Variables (Bash)
set -uo pipefail

LOCAL="only in this shell"     # shell variable (NOT exported)
export SHARED="visible to children"

echo "=== both readable here ==="
echo "LOCAL  = $LOCAL"
echo "SHARED = $SHARED"

echo "=== a child process inherits only the EXPORTED one ==="
bash -c 'echo "child LOCAL = [${LOCAL:-EMPTY}]   child SHARED = [$SHARED]"'

echo "=== promote LOCAL to the environment, then re-check ==="
export LOCAL
bash -c 'echo "after export, child LOCAL = [$LOCAL]"'

echo "=== where they show up ==="
echo "env (exported only) grep SHARED:"; env | grep '^SHARED='
echo "set (all shell vars) grep LOCAL:"; set | grep '^LOCAL=' || true

