# Practice — Killing Processes

1. **Politely terminate** process 4321.
   <details><summary>Solution</summary>

   ```bash
   kill 4321        # sends SIGTERM
   ```
   </details>

2. **Force-kill** a stuck process.
   <details><summary>Solution</summary>

   ```bash
   kill -9 4321     # SIGKILL
   ```
   </details>

3. **List all signal names.**
   <details><summary>Solution</summary>

   ```bash
   kill -l
   ```
   </details>

4. **Kill a process by name.**
   <details><summary>Solution</summary>

   ```bash
   pkill firefox
   ```
   </details>

5. **Kill by matching the full command line.**
   <details><summary>Solution</summary>

   ```bash
   pkill -f "node server.js"
   ```
   </details>

6. **Kill every instance** of `sleep`.
   <details><summary>Solution</summary>

   ```bash
   killall sleep
   ```
   </details>

7. **Difference between TERM and KILL?**
   <details><summary>Solution</summary>

   ```text
   TERM (15) politely asks the process to shut down; it can clean up or ignore.
   KILL (9) is forceful and cannot be caught or ignored — no cleanup. Use TERM
   first.
   ```
   </details>

8. **Kill a background job by its job number.**
   <details><summary>Solution</summary>

   ```bash
   kill %1
   ```
   </details>

9. **Send SIGHUP** (e.g. to make a daemon reload config).
   <details><summary>Solution</summary>

   ```bash
   kill -HUP "$pid"
   ```
   </details>

10. **Find and kill** the process using port 8080 (sketch).
    <details><summary>Solution</summary>

    ```bash
    pid=$(lsof -ti :8080)     # or: fuser 8080/tcp
    [ -n "$pid" ] && kill "$pid"
    ```
    </details>
