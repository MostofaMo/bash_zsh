# Practice — Security Best Practices

1. **Fix the danger:** `rm -rf $dir/*`
   <details><summary>Solution</summary>

   ```bash
   rm -rf -- "$dir"/*    # quote; and validate $dir is non-empty first
   [[ -n "$dir" ]] || exit 1
   ```
   </details>

2. **Why avoid `eval "$user_input"`?**
   <details><summary>Solution</summary>

   It executes arbitrary code from untrusted data — classic command injection.
   </details>

3. **Build a command from variable args safely.**
   <details><summary>Solution</summary>

   ```bash
   cmd=(rsync -a -- "$src" "$dst"); "${cmd[@]}"
   ```
   </details>

4. **Create a file readable only by you.**
   <details><summary>Solution</summary>

   ```bash
   umask 077; echo data > f      # or: touch f; chmod 600 f
   ```
   </details>

5. **Why is passing a password as a CLI argument bad?**
   <details><summary>Solution</summary>

   It's visible to any user via `ps`/`/proc`. Use env vars or a protected file
   instead.
   </details>

6. **Make a safe temporary file.**
   <details><summary>Solution</summary>

   ```bash
   tmp="$(mktemp)"; trap 'rm -f "$tmp"' EXIT
   ```
   </details>

7. **What's wrong with `curl URL | sudo bash`?**
   <details><summary>Solution</summary>

   You run unreviewed, possibly attacker-controlled code as root. Download, verify a
   checksum/signature, inspect, then run.
   </details>

8. **Refuse to run if a required variable is unset.**
   <details><summary>Solution</summary>

   ```bash
   : "${TARGET:?TARGET must be set}"
   ```
   </details>

9. **Why quote in Zsh even though it doesn't word-split?**
   <details><summary>Solution</summary>

   Portability and clarity — the script may run under bash, and quoting still
   matters for empty values, globbing, and readability.
   </details>

10. **Drop a file's permissions so only the owner can read/write.**
    <details><summary>Solution</summary>

    ```bash
    chmod 600 file
    ```
    </details>
