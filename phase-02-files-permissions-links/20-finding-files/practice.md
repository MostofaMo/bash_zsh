# Practice — Finding Files

1. **Find all `.txt` files** below the current directory.
   <details><summary>Solution</summary>

   ```bash
   find . -name '*.txt'
   ```
   </details>

2. **Find only directories** named `cache`.
   <details><summary>Solution</summary>

   ```bash
   find . -type d -name cache
   ```
   </details>

3. **Case-insensitive name search** for `readme`.
   <details><summary>Solution</summary>

   ```bash
   find . -iname 'readme*'
   ```
   </details>

4. **Find files larger than 100 MB.**
   <details><summary>Solution</summary>

   ```bash
   find . -type f -size +100M
   ```
   </details>

5. **Find files modified in the last 24 hours.**
   <details><summary>Solution</summary>

   ```bash
   find . -mtime -1
   # Zsh glob: ls **/*(.mh-24)
   ```
   </details>

6. **Find and delete all `*.tmp`.**
   <details><summary>Solution</summary>

   ```bash
   find . -name '*.tmp' -delete
   ```
   </details>

7. **Make every `.sh` under a tree executable.**
   <details><summary>Solution</summary>

   ```bash
   find . -name '*.sh' -exec chmod +x {} +
   ```
   </details>

8. **Find empty files.**
   <details><summary>Solution</summary>

   ```bash
   find . -type f -empty
   ```
   </details>

9. **Use `locate`** to find `sshd_config` quickly (update DB first).
   <details><summary>Solution</summary>

   ```bash
   sudo updatedb        # refresh the database
   locate sshd_config
   ```
   </details>

10. **Find all `.log` files and show their total size.**
    - *Hint:* pipe to `du` or `xargs`.
    <details><summary>Solution</summary>

    ```bash
    find . -name '*.log' -print0 | du -ch --files0-from=- | tail -n1
    # simpler: find . -name '*.log' -exec du -ch {} + | tail -n1
    ```
    </details>
