# Practice — Scheduling (cron & at)

1. **List your current cron jobs.**
   <details><summary>Solution</summary>

   ```bash
   crontab -l
   ```
   </details>

2. **Open your crontab for editing.**
   <details><summary>Solution</summary>

   ```bash
   crontab -e
   ```
   </details>

3. **Write a schedule** for "every day at 02:00".
   <details><summary>Solution</summary>

   ```text
   0 2 * * *  /path/to/backup.sh
   ```
   </details>

4. **Write "every 15 minutes".**
   <details><summary>Solution</summary>

   ```text
   */15 * * * *  /path/to/check.sh
   ```
   </details>

5. **Write "weekdays at 9am".**
   <details><summary>Solution</summary>

   ```text
   0 9 * * 1-5  /path/to/report.sh
   ```
   </details>

6. **Run something once at boot.**
   <details><summary>Solution</summary>

   ```text
   @reboot  /path/to/startup.sh
   ```
   </details>

7. **Schedule a one-off command** for 10pm tonight.
   <details><summary>Solution</summary>

   ```bash
   echo "/usr/bin/cleanup.sh" | at 22:00
   ```
   </details>

8. **List and remove pending `at` jobs.**
   <details><summary>Solution</summary>

   ```bash
   atq          # list
   atrm 2       # remove job number 2
   ```
   </details>

9. **Why do cron jobs often fail with "command not found"?**
   <details><summary>Solution</summary>

   ```text
   Cron runs with a minimal environment and PATH. Use absolute paths (e.g.
   /usr/bin/python3) and set any needed variables in the script or crontab.
   ```
   </details>

10. **Capture a cron job's output** to a log (and errors).
    <details><summary>Solution</summary>

    ```text
    0 2 * * *  /path/backup.sh >> /var/log/backup.log 2>&1
    ```
    </details>
