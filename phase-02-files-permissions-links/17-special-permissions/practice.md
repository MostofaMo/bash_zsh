# Practice — Special Permissions

1. **Find a setuid program** on your system and show its perms.
   <details><summary>Solution</summary>

   ```bash
   ls -l /usr/bin/passwd   # -rwsr-xr-x
   ```
   </details>

2. **Confirm `/tmp` is sticky.**
   <details><summary>Solution</summary>

   ```bash
   ls -ld /tmp     # drwxrwxrwt — the final 't' is the sticky bit
   ```
   </details>

3. **What does the sticky bit do on a shared directory?**
   <details><summary>Solution</summary>

   ```text
   It restricts deletion: only a file's owner (or root) may remove it, even if
   others can write to the directory.
   ```
   </details>

4. **Add setgid to a directory** so new files inherit its group.
   <details><summary>Solution</summary>

   ```bash
   chmod g+s shared/      # or: chmod 2775 shared/
   ```
   </details>

5. **Add the sticky bit** to a directory.
   <details><summary>Solution</summary>

   ```bash
   chmod +t shared/       # or: chmod 1777 shared/
   ```
   </details>

6. **Set setuid numerically** on a program to mode 4755.
   <details><summary>Solution</summary>

   ```bash
   chmod 4755 myprog
   ```
   </details>

7. **Read `-rwsr-xr-x`:** which special bit is set?
   <details><summary>Solution</summary>

   ```text
   setuid — the 's' replaces the owner's execute bit.
   ```
   </details>

8. **Read `drwxrwsr-x`:** which special bit is set?
   <details><summary>Solution</summary>

   ```text
   setgid — the 's' is in the GROUP execute position, on a directory.
   ```
   </details>

9. **Find ALL setuid files** on the system (security audit).
   <details><summary>Solution</summary>

   ```bash
   find / -perm -4000 -type f 2>/dev/null
   ```
   </details>

10. **Why is setuid a security risk?**
    <details><summary>Solution</summary>

    ```text
    A setuid-root program runs as root for anyone who executes it. A bug in it
    can be exploited to gain root privileges, so such files must be audited.
    ```
    </details>
