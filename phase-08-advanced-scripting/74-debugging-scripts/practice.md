# Practice — Debugging Scripts

1. **Trace a whole script** when running it.
   <details><summary>Solution</summary>

   ```bash
   bash -x script.sh
   ```
   </details>

2. **Trace just one section** of code.
   <details><summary>Solution</summary>

   ```bash
   set -x
   problem_area
   set +x
   ```
   </details>

3. **Check a script's syntax** without running it.
   <details><summary>Solution</summary>

   ```bash
   bash -n script.sh
   ```
   </details>

4. **Turn on strict mode** at the top of a script.
   <details><summary>Solution</summary>

   ```bash
   set -euo pipefail
   ```
   </details>

5. **What does each strict-mode flag do?**
   <details><summary>Solution</summary>

   ```text
   -e exit on error; -u error on unset variables; -o pipefail make a pipeline
   fail if any stage fails.
   ```
   </details>

6. **Print a variable with its attributes.**
   <details><summary>Solution</summary>

   ```bash
   declare -p var   # Bash
   typeset -p var   # Zsh
   ```
   </details>

7. **Add line numbers to the trace output.**
   <details><summary>Solution</summary>

   ```bash
   PS4='+ ${LINENO}: '
   set -x
   ```
   </details>

8. **Write a DEBUG-gated logging helper.**
   <details><summary>Solution</summary>

   ```bash
   dbg() { [[ ${DEBUG:-0} == 1 ]] && echo "DBG: $*" >&2; }
   ```
   </details>

9. **Find why a pipeline "succeeds" despite a failing stage.**
   <details><summary>Solution</summary>

   ```bash
   set -o pipefail   # now the pipeline's status reflects any failed stage
   ```
   </details>

10. **Combine tracing with a log file** capturing both output and errors.
    <details><summary>Solution</summary>

    ```bash
    bash -x script.sh > run.log 2>&1
    # then inspect run.log to see each executed command and its output
    ```
    </details>
