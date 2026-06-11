#!/usr/bin/env bash
# 108 — Shell in CI/CD (Bash) — simulates a CI job locally, with proper failure semantics.
set -uo pipefail   # (demo flips err-exit on/off deliberately below)
base="$(mktemp -d)"; cd "$base"

# A "build step" that returns a status, like a CI command would.
step() {
  local name="$1"; shift
  echo "::group::$name"           # GitHub Actions-style log grouping
  if "$@"; then
    echo "  ✓ $name passed"; echo "::endgroup::"; return 0
  else
    local rc=$?
    echo "  ✗ $name FAILED (exit $rc)" >&2; echo "::endgroup::"; return $rc
  fi
}

# Fake build/test commands:
lint()  { echo "    linting..."; true;  }
test_() { echo "    testing..."; true;  }
deploy(){ echo "    deploying..."; echo "    (only on main)"; true; }

echo "=== read config from the environment (no interactive prompts) ==="
BRANCH="${CI_BRANCH:-main}"          # CI provides these; we default for the demo
echo "branch = $BRANCH"

echo
echo "=== run the pipeline; stop at first failure ==="
overall=0
step "lint" lint   || overall=$?
[[ $overall -eq 0 ]] && { step "test" test_ || overall=$?; }
if [[ $overall -eq 0 && "$BRANCH" == "main" ]]; then
  step "deploy" deploy || overall=$?
else
  echo "skipping deploy (branch is not main)"
fi

echo
echo "=== handling secrets safely ==="
API_TOKEN="${API_TOKEN:-<would-come-from-CI-secrets>}"
echo "token length: ${#API_TOKEN} (never printed the value itself)"

echo
echo "pipeline exit status: $overall (0 = green build)"
cd / && rm -rf "$base"
exit "$overall"

