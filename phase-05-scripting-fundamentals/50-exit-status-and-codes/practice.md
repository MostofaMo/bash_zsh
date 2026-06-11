# Practice — Exit Status and Codes

1. **What exit status means success?**
   <details><summary>Solution</summary>

   ```text
   0. Any non-zero value indicates some kind of failure.
   ```
   </details>

2. **Print the exit status** of the last command.
   <details><summary>Solution</summary>

   ```bash
   echo "$?"
   ```
   </details>

3. **Run a command and react** only if it succeeded.
   <details><summary>Solution</summary>

   ```bash
   mkdir build && echo "created"
   ```
   </details>

4. **React only on failure.**
   <details><summary>Solution</summary>

   ```bash
   ping -c1 host >/dev/null 2>&1 || echo "host down"
   ```
   </details>

5. **End a script with a custom error code.**
   <details><summary>Solution</summary>

   ```bash
   exit 2
   ```
   </details>

6. **Write a function that returns success if a file exists.**
   <details><summary>Solution</summary>

   ```bash
   exists() { [ -e "$1" ]; }
   exists /etc/hosts && echo "yes"
   ```
   </details>

7. **Capture an exit status** into a variable for later use.
   <details><summary>Solution</summary>

   ```bash
   somecmd; rc=$?
   echo "exit code was $rc"
   ```
   </details>

8. **What does exit code 127 usually mean?**
   <details><summary>Solution</summary>

   ```text
   "Command not found" — the shell couldn't locate the program.
   ```
   </details>

9. **Make a pipeline fail if any stage fails.**
   <details><summary>Solution</summary>

   ```bash
   set -o pipefail
   false | sort   # now reports failure
   ```
   </details>

10. **Inspect each pipeline stage's status.**
    <details><summary>Solution</summary>

    ```bash
    false | true | false
    echo "${PIPESTATUS[@]}"   # Bash
    echo "$pipestatus"        # Zsh
    ```
    </details>
