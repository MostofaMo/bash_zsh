# Practice — until Loops

1. **Count 1 to 5** using `until`.
   <details><summary>Solution</summary>

   ```bash
   i=1; until (( i > 5 )); do echo "$i"; (( i++ )); done
   ```
   </details>

2. **Rewrite `while ! cond`** as an `until`.
   <details><summary>Solution</summary>

   ```text
   while ! cond; do ...; done   ==   until cond; do ...; done
   ```
   </details>

3. **Wait until a file `done.txt` exists.**
   <details><summary>Solution</summary>

   ```bash
   until [ -f done.txt ]; do sleep 1; done
   ```
   </details>

4. **Retry a command until it succeeds.**
   <details><summary>Solution</summary>

   ```bash
   until myservice-check; do sleep 2; done
   ```
   </details>

5. **Count down from 5 to 1** with `until`.
   <details><summary>Solution</summary>

   ```bash
   i=5; until (( i < 1 )); do echo "$i"; (( i-- )); done
   ```
   </details>

6. **Loop until user types `quit`.**
   <details><summary>Solution</summary>

   ```bash
   ans=""
   until [[ $ans == quit ]]; do read -rp "> " ans; done
   ```
   </details>

7. **Poll a URL until it returns 200** (sketch).
   <details><summary>Solution</summary>

   ```bash
   until curl -sf http://localhost:8080/health >/dev/null; do sleep 1; done
   echo "service healthy"
   ```
   </details>

8. **Cap retries at 5**, then report failure.
   <details><summary>Solution</summary>

   ```bash
   n=0
   until task_ok; do
     (( ++n >= 5 )) && { echo "failed after $n"; break; }
     sleep 1
   done
   ```
   </details>

9. **When is `until` clearer than `while`?**
   <details><summary>Solution</summary>

   ```text
   When you naturally think in terms of the STOPPING condition ("until ready",
   "until it succeeds"), avoiding a double-negative `while ! ...`.
   ```
   </details>

10. **Wait until a process named `myapp` is running.**
    <details><summary>Solution</summary>

    ```bash
    until pgrep -x myapp >/dev/null; do sleep 1; done
    echo "myapp started"
    ```
    </details>
