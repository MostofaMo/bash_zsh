#!/usr/bin/env bash
# 58 — until Loops (Bash)
set -uo pipefail

echo "=== count up: until i > 5 ==="
i=1
until (( i > 5 )); do printf '%d ' "$i"; (( i++ )); done; echo

echo "=== until vs while (equivalent) ==="
echo "until (( i > 5 ))  ==  while (( i <= 5 ))"

echo "=== poll until a flag file appears (simulated) ==="
base="$(mktemp -d)"; flag="$base/ready.flag"
# Create the flag after a moment in the background:
( sleep 0.2; touch "$flag" ) &
tries=0
until [ -f "$flag" ]; do
  (( tries++ ))
  sleep 0.05
done
echo "flag appeared after ~$tries checks"
wait; rm -rf "$base"

echo "=== retry with a cap ==="
attempt=0
until (( attempt >= 3 )); do
  (( attempt++ ))
  echo "attempt $attempt"
done
echo "gave up after $attempt attempts"

