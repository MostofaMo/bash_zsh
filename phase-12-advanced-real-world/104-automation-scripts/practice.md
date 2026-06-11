# Practice — Automation Scripts

1. **Name a backup file with today's date.**
   <details><summary>Solution</summary>

   ```bash
   out="backup-$(date +%F).tar.gz"
   ```
   </details>

2. **Create a gzip tarball of a directory.**
   <details><summary>Solution</summary>

   ```bash
   tar -czf out.tar.gz -C /path/to/src .
   ```
   </details>

3. **Write a file atomically (temp then move).**
   <details><summary>Solution</summary>

   ```bash
   echo data > file.tmp && mv file.tmp file
   ```
   </details>

4. **Support a `--dry-run` flag that prints instead of executing.**
   <details><summary>Solution</summary>

   ```bash
   run() { if [[ $DRY == 1 ]]; then echo "DRY: $*"; else "$@"; fi; }
   ```
   </details>

5. **Append a timestamped line to a logfile.**
   <details><summary>Solution</summary>

   ```bash
   echo "[$(date +%F\ %T)] started" >> run.log
   ```
   </details>

6. **Keep only the 7 newest backups, delete the rest.**
   <details><summary>Solution</summary>

   ```bash
   ls -1t backup-*.tar.gz | tail -n +8 | xargs -r rm -f
   ```
   </details>

7. **Sync a directory to a remote with rsync (mirror).**
   <details><summary>Solution</summary>

   ```bash
   rsync -aP --delete src/ user@host:/dest/
   ```
   </details>

8. **Make the script exit non-zero if the backup command fails.**
   <details><summary>Solution</summary>

   ```bash
   tar -czf out.tgz -C src . || exit 1   # or rely on set -e
   ```
   </details>

9. **Find and delete files older than 30 days.**
   <details><summary>Solution</summary>

   ```bash
   find /path -type f -mtime +30 -delete
   ```
   </details>

10. **Make the script idempotent for creating a directory.**
    <details><summary>Solution</summary>

    ```bash
    mkdir -p /path/to/dir   # no error if it already exists
    ```
    </details>
