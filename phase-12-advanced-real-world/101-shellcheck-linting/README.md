# 101 — ShellCheck & Linting

## What it is
**ShellCheck** is a static analyzer that reads your shell scripts and warns about
bugs, quoting mistakes, and non-portable constructs — before you run them. **`shfmt`**
is a companion that auto-formats scripts.

## Why it matters
Most shell bugs are quoting and word-splitting mistakes that ShellCheck catches
instantly. It's the single highest-value tool for writing correct scripts.

## Key concepts (in plain language)
- **Run it**: `shellcheck script.sh`. It prints codes like **SC2086** (unquoted
  variable) with an explanation.
- **Severity**: `-S error|warning|info|style` filters output.
- **Inline ignore**: `# shellcheck disable=SC2086` above a line, with a reason.
- **Pick the dialect**: `# shellcheck shell=bash` at the top, or `-s bash`.
- **`shfmt -w -i 2 script.sh`** — reformat in place with 2-space indent.
- Wire it into editors, pre-commit hooks, and CI.

## Examples
```bash
shellcheck myscript.sh
shellcheck -S warning *.sh         # only warnings and worse
shfmt -d script.sh                 # show formatting diff
echo 'rm $file' | shellcheck -     # check from stdin
```

## Bash vs Zsh Differences
**ShellCheck targets POSIX sh, bash, dash, ksh — *not* Zsh.** Running it on a
`.zsh` file with Zsh-only syntax will mislead you. For Zsh, rely on `zsh -n file`
(syntax check) and careful testing. shfmt likewise targets POSIX/bash, not Zsh.

