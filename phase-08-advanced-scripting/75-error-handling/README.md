# 75 — Error Handling

## What it is
Writing scripts that detect failures and respond sensibly — instead of charging
ahead after something broke. Built on exit status (topic 50), strict mode, and
explicit checks.

## Why it matters
A backup script that ignores a failed copy, or a deploy that continues after a
failed build, causes real damage. Good error handling makes scripts safe.

## Key concepts (in plain language)
- **Strict mode:** `set -euo pipefail` — stop on errors, unset vars, pipe failures.
- **Check explicitly:** `cmd || { echo "failed" >&2; exit 1; }`.
- **`trap ... ERR`** (Bash) — run a handler whenever a command fails.
- **`die` helper:** a function that prints to stderr and exits non-zero.
- Validate inputs early; fail fast with clear messages on **stderr**.
- Note `set -e` has gotchas (it ignores failures in `if`, `&&`, etc.) — explicit
  checks are often clearer for critical steps.

## Examples
```bash
set -euo pipefail
die() { echo "Error: $*" >&2; exit 1; }
[[ -f "$1" ]] || die "file '$1' not found"
cp "$1" /backup/ || die "backup failed"
trap 'die "command failed at line $LINENO"' ERR
```

## Bash vs Zsh Differences
- **`set -e/-u/-o pipefail`, `||`, `die` patterns** — work in both.
- **`trap ... ERR`:** Bash supports the `ERR` pseudo-signal trap. **Zsh** uses
  `TRAPERR()` or `trap ... ERR` as well, but the semantics of `set -e` differ
  subtly between the shells in edge cases. For portable robustness, prefer
  **explicit `|| die ...` checks** over relying solely on `set -e`.

