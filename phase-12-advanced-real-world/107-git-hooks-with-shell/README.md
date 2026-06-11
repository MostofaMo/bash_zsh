# 107 — Git Hooks with Shell

## What it is
**Git hooks** are scripts Git runs automatically at points in its workflow — before a
commit, before a push, after a merge. They live in `.git/hooks/` and are usually
shell scripts.

## Why it matters
Hooks enforce quality automatically: run tests before pushing, lint and format before
committing, reject commits with secrets. The checks happen without anyone remembering.

## Key concepts (in plain language)
- **Location**: `.git/hooks/`; activate by naming a file exactly (e.g.
  `pre-commit`) and making it **executable**. `.sample` files are templates.
- **Common hooks**: `pre-commit` (before a commit is created), `commit-msg`
  (validate the message), `pre-push` (before sending to remote), `post-merge`.
- **Exit status decides**: non-zero **aborts** the operation.
- **Get staged files**: `git diff --cached --name-only --diff-filter=ACM`.
- **Shareable hooks**: keep them in-repo and set `git config core.hooksPath hooks/`,
  or use a manager like **pre-commit** / **husky**.

## Examples
```bash
# .git/hooks/pre-commit  (make executable: chmod +x)
#!/usr/bin/env bash
set -euo pipefail
files=$(git diff --cached --name-only --diff-filter=ACM | grep '\.sh$' || true)
[[ -z "$files" ]] && exit 0
shellcheck $files            # fail (non-zero) blocks the commit
```

## Bash vs Zsh Differences
**Same in both** — the hook runs under its own shebang, independent of your login
shell. Write `#!/usr/bin/env bash` (most portable) or `zsh`; Git just executes the
file and checks the exit code.

