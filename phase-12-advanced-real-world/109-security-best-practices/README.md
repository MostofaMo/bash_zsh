# 109 — Security Best Practices

## What it is
Habits that keep shell scripts from becoming security holes: safe quoting, careful
handling of untrusted input, protecting secrets, and least-privilege execution.

## Why it matters
A careless script can delete the wrong files, leak credentials, or run attacker-
controlled code. Most shell vulnerabilities are preventable with a few firm rules.

## Key concepts (in plain language)
- **Quote everything**: `"$var"`, `"${arr[@]}"`. Unquoted expansion enables
  word-splitting and globbing attacks.
- **Never `eval` untrusted input**; avoid building commands from user data. Prefer
  arrays for argument lists.
- **Secrets**: keep them in env vars or files with strict perms (`chmod 600`); don't
  hardcode, don't pass on the command line (visible in `ps`), don't log them.
- **`set -euo pipefail`** and validate inputs before acting.
- **Least privilege**: don't run as root unless required; use `sudo` narrowly.
- **Safe temp files**: `mktemp` (never predictable names in `/tmp`).
- **Verify downloads** (checksums/signatures) before executing them — never blindly
  `curl ... | sudo bash` from an untrusted source.

## Examples
```bash
cmd=(rsync -a -- "$src" "$dest")   # array: no re-splitting/injection
"${cmd[@]}"
chmod 600 ~/.config/app/token       # lock down a secret file
tmp="$(mktemp)"; trap 'rm -f "$tmp"' EXIT
```

## Bash vs Zsh Differences
**Mostly the same.** One important nuance: **Bash word-splits unquoted variables;
Zsh does not** (by default), so some injection bugs are less likely in Zsh — but you
should quote in *both* for portability and clarity. `eval` is equally dangerous in
each.

