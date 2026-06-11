# Practice — Traps and Signal Handling

1. **Run a cleanup command on script exit.**
   <details><summary>Solution</summary>

   ```bash
   trap 'rm -f /tmp/lock' EXIT
   ```
   </details>

2. **Create a temp dir and auto-remove it** on exit.
   <details><summary>Solution</summary>

   ```bash
   tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
   ```
   </details>

3. **Catch Ctrl+C** and print a message.
   <details><summary>Solution</summary>

   ```bash
   trap 'echo "interrupted"; exit 130' INT
   ```
   </details>

4. **Which signal is Ctrl+C?**
   <details><summary>Solution</summary>

   ```text
   SIGINT (INT). By convention scripts exit with code 130 after it.
   ```
   </details>

5. **Ignore the TERM signal.**
   <details><summary>Solution</summary>

   ```bash
   trap '' TERM
   ```
   </details>

6. **Reset a signal to default behavior.**
   <details><summary>Solution</summary>

   ```bash
   trap - INT
   ```
   </details>

7. **Use one handler for INT and TERM.**
   <details><summary>Solution</summary>

   ```bash
   trap 'echo bye; exit' INT TERM
   ```
   </details>

8. **Why is `EXIT` special?**
   <details><summary>Solution</summary>

   ```text
   It's a pseudo-signal that runs whenever the script exits — normal end, error,
   or signal — making it ideal for guaranteed cleanup.
   ```
   </details>

9. **Print a message when the terminal closes (HUP).**
   <details><summary>Solution</summary>

   ```bash
   trap 'echo "terminal closed"' HUP
   ```
   </details>

10. **Implement a lock file** that's always removed, even on Ctrl+C.
    <details><summary>Solution</summary>

    ```bash
    lock=/tmp/myapp.lock
    : > "$lock"
    trap 'rm -f "$lock"' EXIT INT TERM
    # ... do work ...
    ```
    </details>
