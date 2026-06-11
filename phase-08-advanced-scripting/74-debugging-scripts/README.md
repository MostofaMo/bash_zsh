# 74 — Debugging Scripts

## What it is
Techniques for finding out *why* a script misbehaves: tracing each command,
checking syntax, printing variables, and failing fast on errors.

## Why it matters
Scripts fail silently or in confusing ways. A few debugging habits turn "it
doesn't work" into "I can see exactly what happened at line 12."

## Key concepts (in plain language)
- **`bash -x script`** or **`set -x`** — *trace*: print each command (with
  expansions) as it runs. Turn off with `set +x`.
- **`bash -n script`** — *syntax check* without running.
- **`set -e`** — exit on the first error; **`set -u`** — error on unset variables;
  **`set -o pipefail`** — a pipeline fails if any stage fails. Combine:
  `set -euo pipefail`.
- **`PS4`** customizes the trace prefix, e.g. show line numbers.
- Sprinkle `echo "DEBUG: var=$var" >&2` or use `declare -p var` to inspect.

## Examples
```bash
set -x; risky_command; set +x      # trace just one part
bash -n script.sh                  # check syntax only
set -euo pipefail                  # strict mode at the top of a script
PS4='+ ${BASH_SOURCE}:${LINENO}: '; set -x   # trace with file:line
declare -p myvar                   # show a variable's value & attributes
```

## Bash vs Zsh Differences
- **`set -x`, `set -e`, `set -u`, `set -o pipefail`, `-n`** — all in both.
- **Trace prefix variable:** Bash uses **`PS4`**; Zsh also uses `PS4` and supports
  rich prompt escapes there. Line-number var is `$LINENO` in both.
- **Inspect a variable:** Bash `declare -p var`; Zsh `typeset -p var`. Same idea.

