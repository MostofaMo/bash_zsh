#!/usr/bin/env zsh
# 108 — Shell in CI/CD (Zsh) — note: most CI runners lack zsh; prefer bash for pipelines.
setopt err_exit no_unset pipe_fail
base="$(mktemp -d)"; cd "$base"

print "If you must use zsh in CI, install it first, e.g.:"
print "  - run: sudo apt-get install -y zsh   # GitHub Actions ubuntu runner"
print
BRANCH="${CI_BRANCH:-main}"
print "branch=$BRANCH"
print "running checks..."
true && print "  ✓ lint"
true && print "  ✓ test"
print "exit 0 = green build"

cd / && rm -rf "$base"

