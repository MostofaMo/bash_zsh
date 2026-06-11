# Practice — Robust, Reusable Scripts

1. **Write the strict-mode line for Bash.**
   <details><summary>Solution</summary>

   ```bash
   set -euo pipefail
   ```
   </details>

2. **Write a `die` function printing to stderr and exiting 1.**
   <details><summary>Solution</summary>

   ```bash
   die() { echo "error: $*" >&2; exit 1; }
   ```
   </details>

3. **Create a temp file and remove it on exit.**
   <details><summary>Solution</summary>

   ```bash
   tmp="$(mktemp)"; trap 'rm -f "$tmp"' EXIT
   ```
   </details>

4. **Why use a `main "$@"` function?**
   <details><summary>Solution</summary>

   It keeps definitions before use, makes the script read top-down, and avoids
   running partial logic if the file is sourced or truncated.
   </details>

5. **Require at least one argument or exit with a usage message.**
   <details><summary>Solution</summary>

   ```bash
   [[ $# -ge 1 ]] || { echo "usage: $0 <arg>" >&2; exit 1; }
   ```
   </details>

6. **What does `pipefail` change?**
   <details><summary>Solution</summary>

   A pipeline's exit status becomes that of the last command to fail, not just the
   final command — so `false | true` reports failure.
   </details>

7. **Make IFS safe against spaces in filenames.**
   <details><summary>Solution</summary>

   ```bash
   IFS=$'\n\t'
   ```
   </details>

8. **Run cleanup on EXIT *and* on Ctrl-C.**
   <details><summary>Solution</summary>

   ```bash
   trap cleanup EXIT INT TERM
   ```
   </details>

9. **Write the Zsh equivalent of `set -euo pipefail`.**
   <details><summary>Solution</summary>

   ```zsh
   setopt err_exit no_unset pipe_fail
   ```
   </details>

10. **Why is `set -e` riskier in Zsh than Bash?**
    <details><summary>Solution</summary>

    Zsh historically does not abort as aggressively inside functions and complex
    constructs, so behaviour can differ — always test under the target shell.
    </details>
