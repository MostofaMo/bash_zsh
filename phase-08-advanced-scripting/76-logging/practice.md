# Practice — Logging

1. **Write a `log` function** that prefixes a timestamp.
   <details><summary>Solution</summary>

   ```bash
   log() { echo "$(date '+%F %T') $*"; }
   ```
   </details>

2. **Add an INFO level** to your log line.
   <details><summary>Solution</summary>

   ```bash
   log() { echo "$(date '+%F %T') [INFO] $*"; }
   ```
   </details>

3. **Send warnings to stderr.**
   <details><summary>Solution</summary>

   ```bash
   warn() { echo "[WARN] $*" >&2; }
   ```
   </details>

4. **Append a log message to a file.**
   <details><summary>Solution</summary>

   ```bash
   echo "$(date '+%T') started" >> app.log
   ```
   </details>

5. **Show on screen AND save to a file** at once.
   <details><summary>Solution</summary>

   ```bash
   log "message" | tee -a app.log
   ```
   </details>

6. **Redirect the rest of a script** to a log file.
   <details><summary>Solution</summary>

   ```bash
   exec >> run.log 2>&1
   ```
   </details>

7. **Why send INFO to stdout but ERROR to stderr?**
   <details><summary>Solution</summary>

   ```text
   It separates diagnostics from results, lets callers redirect/grep errors
   independently, and keeps error visibility even when stdout is captured.
   ```
   </details>

8. **Log to the system journal** with a tag.
   <details><summary>Solution</summary>

   ```bash
   logger -t mybackup "backup completed"
   # read it back: journalctl -t mybackup
   ```
   </details>

9. **Include the script name and PID** in each line.
   <details><summary>Solution</summary>

   ```bash
   log() { echo "$(date '+%T') ${0##*/}[$$]: $*"; }
   ```
   </details>

10. **Add log rotation by date** (write to a dated file).
    <details><summary>Solution</summary>

    ```bash
    logfile="app-$(date +%F).log"
    echo "$(date '+%T') entry" >> "$logfile"
    ```
    </details>
