# Practice — source vs Execute

1. **Execute a script** in a new shell.
   <details><summary>Solution</summary>

   ```bash
   ./script.sh        # or: bash script.sh
   ```
   </details>

2. **Source a script** into your current shell.
   <details><summary>Solution</summary>

   ```bash
   source script.sh   # or: . script.sh
   ```
   </details>

3. **Why doesn't `cd` inside an executed script change your directory?**
   <details><summary>Solution</summary>

   ```text
   Execution runs the script in a separate child process; its directory change
   applies only to that process and is gone when it exits.
   ```
   </details>

4. **Make a script's `cd` affect your shell.**
   <details><summary>Solution</summary>

   ```bash
   source script.sh   # runs in your current shell
   ```
   </details>

5. **Apply changes to `~/.bashrc`** without logging out.
   <details><summary>Solution</summary>

   ```bash
   source ~/.bashrc
   ```
   </details>

6. **Load shared functions** from a library file, then call one.
   <details><summary>Solution</summary>

   ```bash
   source ./lib.sh
   myfunc
   ```
   </details>

7. **Why use `return` instead of `exit`** in a sourced file?
   <details><summary>Solution</summary>

   ```text
   `exit` in a sourced file terminates your CURRENT shell. `return` just ends the
   sourced script and keeps your session alive.
   ```
   </details>

8. **What's the POSIX form of `source`?**
   <details><summary>Solution</summary>

   ```bash
   . script.sh        # the dot is the portable POSIX operator
   ```
   </details>

9. **Detect whether a script is being sourced or executed** (Bash).
   <details><summary>Solution</summary>

   ```bash
   if [[ "${BASH_SOURCE[0]}" != "$0" ]]; then echo "sourced"; else echo "executed"; fi
   ```
   </details>

10. **Set an environment variable in your shell** from a script.
    <details><summary>Solution</summary>

    ```bash
    # In env.sh:  export API=key
    source env.sh        # now API is set in your shell
    echo "$API"
    ```
    </details>
