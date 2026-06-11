#!/usr/bin/env zsh
# 101 — Linting (Zsh) — ShellCheck does NOT support zsh; use 'zsh -n'.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

cat > maybe.zsh <<'Z'
#!/usr/bin/env zsh
print "hello"
for f in *.txt(N); print $f
Z

echo "ShellCheck targets sh/bash/ksh, not zsh. For zsh, syntax-check with 'zsh -n':"
if command -v zsh >/dev/null 2>&1; then
  zsh -n maybe.zsh && echo "  zsh -n: syntax OK"
else
  echo "  (zsh not installed here; on your machine: zsh -n maybe.zsh)"
fi

cd / && rm -rf "$base"

