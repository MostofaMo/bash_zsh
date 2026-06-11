# 108 — Shell in CI/CD

## What it is
Continuous Integration / Continuous Deployment pipelines (GitHub Actions, GitLab CI,
Jenkins) are, under the hood, **shell scripts run by a machine**. Writing CI-safe
shell is a distinct skill.

## Why it matters
Flaky pipelines usually come from shell mistakes: unset variables, ignored failures,
or assuming an interactive environment. Solid shell habits make CI reliable.

## Key concepts (in plain language)
- **Fail fast**: start scripts with `set -euo pipefail` so a failing step stops the
  job (CI often doesn't do this for you).
- **No interactivity**: no prompts, no `read`; pass config via env vars / flags.
- **Secrets via env**: read from the environment (`$API_TOKEN`); never echo them.
- **Exit codes are the contract**: the job passes iff your script exits 0.
- **`steps` are often separate shells** — don't rely on a variable set in a previous
  step unless you export it the CI's way (e.g. `$GITHUB_ENV`).
- **Caching & artifacts**: produced files, not shell state, persist between jobs.

## Examples
```yaml
# GitHub Actions step
- name: Test
  run: |
    set -euo pipefail
    ./scripts/lint.sh
    ./scripts/test.sh
```

## Bash vs Zsh Differences
**Bash is the default** on most CI runners (and `sh`/`dash` on some). **Zsh is usually
not installed** on CI images, so prefer `#!/usr/bin/env bash` (or POSIX `sh`) for
pipeline scripts. If you need Zsh, install it as an explicit step first.

