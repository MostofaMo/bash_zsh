# Practice — Monitoring & Logs

1. **Show disk usage of all filesystems, human-readable.**
   <details><summary>Solution</summary>

   ```bash
   df -h
   ```
   </details>

2. **Show the total size of your home directory.**
   <details><summary>Solution</summary>

   ```bash
   du -sh ~
   ```
   </details>

3. **Follow `/var/log/syslog` live.**
   <details><summary>Solution</summary>

   ```bash
   tail -f /var/log/syslog
   ```
   </details>

4. **Show the last 100 journal lines for the `ssh` unit.**
   <details><summary>Solution</summary>

   ```bash
   journalctl -u ssh -n 100
   ```
   </details>

5. **Show journal entries since "1 hour ago".**
   <details><summary>Solution</summary>

   ```bash
   journalctl --since "1 hour ago"
   ```
   </details>

6. **Find the 5 largest subdirectories of the current directory.**
   <details><summary>Solution</summary>

   ```bash
   du -h --max-depth=1 . | sort -hr | head -n 5
   ```
   </details>

7. **Watch memory update every 2 seconds.**
   <details><summary>Solution</summary>

   ```bash
   watch -n 2 free -h
   # or: vmstat 2
   ```
   </details>

8. **Grep the last 200 syslog lines for the word "error" (case-insensitive).**
   <details><summary>Solution</summary>

   ```bash
   tail -n 200 /var/log/syslog | grep -i error
   ```
   </details>

9. **Show only kernel messages from the current boot.**
   <details><summary>Solution</summary>

   ```bash
   journalctl -k -b
   ```
   </details>

10. **Follow the journal but only for priority "err" and worse.**
    <details><summary>Solution</summary>

    ```bash
    journalctl -f -p err
    ```
    </details>
