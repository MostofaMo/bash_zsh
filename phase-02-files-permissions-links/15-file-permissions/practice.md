# Practice — File Permissions

1. **Show permissions** of a file in long format.
   <details><summary>Solution</summary>

   ```bash
   ls -l file.txt
   ```
   </details>

2. **Make a script executable.**
   <details><summary>Solution</summary>

   ```bash
   chmod +x script.sh
   ```
   </details>

3. **Decode `-rwxr-xr--`:** who can do what?
   <details><summary>Solution</summary>

   ```text
   Owner: read+write+execute. Group: read+execute. Others: read only.
   ```
   </details>

4. **Set a file to `644`** and say what that means.
   <details><summary>Solution</summary>

   ```bash
   chmod 644 file.txt   # rw-r--r--: owner read/write, others read
   ```
   </details>

5. **Make a file private to its owner** (`600`).
   <details><summary>Solution</summary>

   ```bash
   chmod 600 secret.txt
   ```
   </details>

6. **What octal is `rwxr-xr-x`?**
   <details><summary>Solution</summary>

   ```text
   755   (7=rwx owner, 5=r-x group, 5=r-x others)
   ```
   </details>

7. **Remove write from group and others** without touching owner.
   <details><summary>Solution</summary>

   ```bash
   chmod go-w file.txt
   ```
   </details>

8. **Give execute to everyone** but only read to others, on a script.
   <details><summary>Solution</summary>

   ```bash
   chmod 755 script.sh   # rwx / r-x / r-x
   ```
   </details>

9. **Make every `.sh` in a folder executable at once.**
   <details><summary>Solution</summary>

   ```bash
   chmod +x *.sh
   ```
   </details>

10. **Recursively set a directory tree** so dirs are 755 and files 644.
    - *Hint:* `find -type d/-type f` with `-exec`.
    <details><summary>Solution</summary>

    ```bash
    find mydir -type d -exec chmod 755 {} +
    find mydir -type f -exec chmod 644 {} +
    ```
    </details>
