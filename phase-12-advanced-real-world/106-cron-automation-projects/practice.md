# Practice — Cron Automation Projects

1. **Write a cron line to run `/x/y.sh` every day at 6:30 AM.**
   <details><summary>Solution</summary>

   ```cron
   30 6 * * * /x/y.sh
   ```
   </details>

2. **Run a job every 15 minutes.**
   <details><summary>Solution</summary>

   ```cron
   */15 * * * * /path/job.sh
   ```
   </details>

3. **Edit your crontab.**
   <details><summary>Solution</summary>

   ```bash
   crontab -e
   ```
   </details>

4. **List your current crontab.**
   <details><summary>Solution</summary>

   ```bash
   crontab -l
   ```
   </details>

5. **Run a script once at every reboot.**
   <details><summary>Solution</summary>

   ```cron
   @reboot /path/startup.sh
   ```
   </details>

6. **Why must cron jobs use absolute paths?**
   <details><summary>Solution</summary>

   Cron runs with a minimal environment and does not load `.bashrc`/`.zshrc`, so
   `PATH` is bare and aliases don't exist.
   </details>

7. **Send a job's stdout and stderr to a log file.**
   <details><summary>Solution</summary>

   ```cron
   0 * * * * /path/job.sh >> /var/log/job.log 2>&1
   ```
   </details>

8. **Run a job only on weekdays (Mon–Fri) at 9 AM.**
   <details><summary>Solution</summary>

   ```cron
   0 9 * * 1-5 /path/job.sh
   ```
   </details>

9. **Install a crontab from a file `mycron`.**
   <details><summary>Solution</summary>

   ```bash
   crontab mycron
   ```
   </details>

10. **Name the systemd alternative to a cron job.**
    <details><summary>Solution</summary>

    A `.timer` unit paired with a `.service` unit (uses `OnCalendar=`).
    </details>
