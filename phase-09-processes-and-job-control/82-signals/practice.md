# Practice — Signals

1. **List all signals** with their numbers.
   <details><summary>Solution</summary>

   ```bash
   kill -l
   ```
   </details>

2. **Which signal does Ctrl+C send?**
   <details><summary>Solution</summary>

   ```text
   SIGINT (2).
   ```
   </details>

3. **Which signal cannot be caught or ignored?**
   <details><summary>Solution</summary>

   ```text
   SIGKILL (9) — and SIGSTOP (19), which forcibly pauses.
   ```
   </details>

4. **Send a polite terminate** to PID 999.
   <details><summary>Solution</summary>

   ```bash
   kill -TERM 999     # or just: kill 999
   ```
   </details>

5. **Tell a daemon to reload its config.**
   <details><summary>Solution</summary>

   ```bash
   kill -HUP "$pid"
   ```
   </details>

6. **Pause and then resume a process.**
   <details><summary>Solution</summary>

   ```bash
   kill -STOP "$pid"
   kill -CONT "$pid"
   ```
   </details>

7. **Handle SIGINT** so Ctrl+C doesn't kill your script outright.
   <details><summary>Solution</summary>

   ```bash
   trap 'echo "ignoring Ctrl+C"' INT
   ```
   </details>

8. **What signal is Ctrl+Z?**
   <details><summary>Solution</summary>

   ```text
   SIGTSTP (20) — terminal stop, which suspends the foreground job.
   ```
   </details>

9. **Find a signal's number** by name.
   <details><summary>Solution</summary>

   ```bash
   kill -l TERM     # prints 15
   ```
   </details>

10. **Why prefer SIGTERM over SIGKILL?**
    <details><summary>Solution</summary>

    ```text
    SIGTERM lets the program run cleanup (flush files, release locks) before
    exiting. SIGKILL stops it instantly with no cleanup, risking corruption.
    ```
    </details>
