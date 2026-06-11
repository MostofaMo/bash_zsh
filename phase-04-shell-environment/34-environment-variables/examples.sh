#!/usr/bin/env bash
# 34 — Environment Variables (Bash)
set -uo pipefail

echo "=== a few common environment variables ==="
echo "HOME = $HOME"
echo "USER = ${USER:-$(whoami)}"
echo "SHELL = $SHELL"
echo "PATH (first entry) = ${PATH%%:*}"

echo "=== list some environment variables ==="
printenv | sort | head -n 5

echo "=== set a variable for THIS shell and export it to children ==="
export GREETING="hello from the environment"
bash -c 'echo "child sees: $GREETING"'    # child process inherits it

echo "=== set a variable for ONE command only ==="
DEMOVAR=just-this bash -c 'echo "one-shot: $DEMOVAR"'
echo "afterwards DEMOVAR is: ${DEMOVAR:-unset}"

echo "=== safely add a folder to PATH (front) ==="
export PATH="$HOME/bin:$PATH"
echo "PATH now starts with: ${PATH%%:*}"

