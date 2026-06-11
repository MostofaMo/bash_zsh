#!/usr/bin/env zsh
# 107 — Git Hooks (Zsh) — a hook can be a zsh script; demo shows the file + exit-code rule.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

cat > pre-commit <<'HOOK'
#!/usr/bin/env zsh
# Reject commits if any staged file is larger than 1MB.
emulate -L zsh
for f in $(git diff --cached --name-only --diff-filter=ACM); do
  if [[ -f $f && $(stat -c%s $f 2>/dev/null || echo 0) -gt 1048576 ]]; then
    print -u2 "pre-commit: $f exceeds 1MB — rejected."
    exit 1
  fi
done
HOOK
chmod +x pre-commit
echo "Sample zsh pre-commit hook (install at .git/hooks/pre-commit, chmod +x):"
cat pre-commit

cd / && rm -rf "$base"

