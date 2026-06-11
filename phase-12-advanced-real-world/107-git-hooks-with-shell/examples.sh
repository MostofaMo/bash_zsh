#!/usr/bin/env bash
# 107 — Git Hooks with Shell (Bash) — builds a throwaway git repo and a real working hook.
set -euo pipefail

if ! command -v git >/dev/null 2>&1; then
  echo "git not installed; skipping live demo. The hook content is shown below."
fi

base="$(mktemp -d)"; cd "$base"

# A self-contained demo repo so we never touch your real repos.
if command -v git >/dev/null 2>&1; then
  git init -q demo
  cd demo
  git config user.email demo@example.com
  git config user.name  Demo

  # Install a pre-commit hook that blocks the word "TODO-BLOCK".
  cat > .git/hooks/pre-commit <<'HOOK'
#!/usr/bin/env bash
set -euo pipefail
# Scan staged files for a forbidden marker.
staged=$(git diff --cached --name-only --diff-filter=ACM)
for f in $staged; do
  if grep -q 'TODO-BLOCK' "$f"; then
    echo "pre-commit: '$f' contains TODO-BLOCK — commit rejected." >&2
    exit 1
  fi
done
echo "pre-commit: checks passed."
HOOK
  chmod +x .git/hooks/pre-commit

  echo "=== attempt a commit that VIOLATES the hook ==="
  echo "x = 1  # TODO-BLOCK" > app.txt
  git add app.txt
  if git commit -q -m "bad" 2>&1; then
    echo "  (unexpected: commit succeeded)"
  else
    echo "  commit correctly blocked by the hook."
  fi

  echo
  echo "=== fix the file and commit again ==="
  echo "x = 1" > app.txt
  git add app.txt
  git commit -q -m "good" && echo "  commit succeeded: $(git log --oneline -1)"
else
  echo "(install git to run the live demo)"
fi

cd / && rm -rf "$base"

