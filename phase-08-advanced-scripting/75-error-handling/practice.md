# Practice — Error Handling

1. **Enable strict mode.**
   <details><summary>Solution</summary>

   ```bash
   set -euo pipefail
   ```
   </details>

2. **Write a `die` helper** (message to stderr, exit 1).
   <details><summary>Solution</summary>

   ```bash
   die() { echo "Error: $*" >&2; exit 1; }
   ```
   </details>

3. **Abort if a file doesn't exist.**
   <details><summary>Solution</summary>

   ```bash
   [[ -f "$f" ]] || die "no such file: $f"
   ```
   </details>

4. **Run a command and handle its failure.**
   <details><summary>Solution</summary>

   ```bash
   cp src dst || die "copy failed"
   ```
   </details>

5. **Require at least one argument.**
   <details><summary>Solution</summary>

   ```bash
   [[ $# -ge 1 ]] || die "usage: $0 <arg>"
   ```
   </details>

6. **Trap any command failure** (Bash ERR).
   <details><summary>Solution</summary>

   ```bash
   trap 'echo "failed at line $LINENO" >&2' ERR
   ```
   </details>

7. **Why send errors to stderr, not stdout?**
   <details><summary>Solution</summary>

   ```text
   So errors don't pollute the script's real output (which may be piped/captured)
   and remain visible/redirectable separately.
   ```
   </details>

8. **Clean up a temp dir even on failure.**
   <details><summary>Solution</summary>

   ```bash
   tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
   ```
   </details>

9. **A gotcha of `set -e`:** name one place it does NOT abort.
   <details><summary>Solution</summary>

   ```text
   Commands in an `if`/`while` condition, in `&&`/`||` chains, or negated with !
   don't trigger set -e. That's why explicit `|| die` checks are often clearer.
   ```
   </details>

10. **Validate a number argument**, exiting with a clear message if invalid.
    <details><summary>Solution</summary>

    ```bash
    [[ "$1" =~ ^[0-9]+$ ]] || die "expected a number, got '$1'"
    ```
    </details>
