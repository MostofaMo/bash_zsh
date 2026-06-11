# 100 — Robust, Reusable Scripts

## What it is
The conventions that separate a throwaway snippet from a script you can trust in
production: a strict mode, clear structure, argument handling, helpful errors, and a
`main` function.

## Why it matters
A robust script fails loudly on the *first* problem instead of silently corrupting
data, and it's readable enough that someone else (or future you) can maintain it.

## Key concepts (in plain language)
- **Strict mode**: `set -euo pipefail` — exit on error, on unset variables, and on
  any failure within a pipeline.
- **`IFS=$'\n\t'`** — safer word-splitting (no surprise splits on spaces).
- **Error helper**: a `die()` function that prints to stderr and exits non-zero.
- **`trap ... EXIT`** — clean up temp files no matter how the script ends.
- **`main "$@"`** — put logic in functions; call `main` last so the file reads top-down.
- **Quote everything**: `"$var"`, `"${array[@]}"`.

## Examples
```bash
#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'
die() { echo "error: $*" >&2; exit 1; }
tmp="$(mktemp)"; trap 'rm -f "$tmp"' EXIT
main() {
  [[ $# -ge 1 ]] || die "usage: $0 <name>"
  echo "hello $1" > "$tmp"; cat "$tmp"
}
main "$@"
```

## Bash vs Zsh Differences
**Mostly the same, two caveats.** `set -euo pipefail` and `trap` work in both. But
**`set -e` is less predictable in Zsh** (it's historically more forgiving inside
functions/conditionals), and Zsh arrays are 1-indexed. For portability, test under the
shell in the shebang. Zsh users sometimes prefer `setopt err_exit no_unset pipe_fail`.

