# Practice — umask

1. **Show your current umask** numerically and symbolically.
   <details><summary>Solution</summary>

   ```bash
   umask
   umask -S
   ```
   </details>

2. **With umask `022`, what mode does a new file get?**
   <details><summary>Solution</summary>

   ```text
   644 (rw-r--r--): base 666 minus 022.
   ```
   </details>

3. **And a new directory?**
   <details><summary>Solution</summary>

   ```text
   755 (rwxr-xr-x): base 777 minus 022.
   ```
   </details>

4. **Set a umask making new files private** to you only.
   <details><summary>Solution</summary>

   ```bash
   umask 077    # files 600, dirs 700
   ```
   </details>

5. **Create a file after setting `umask 077`** and verify its mode.
   <details><summary>Solution</summary>

   ```bash
   umask 077; touch secret; ls -l secret   # -rw-------
   ```
   </details>

6. **Why don't new files get execute permission by default?**
   <details><summary>Solution</summary>

   ```text
   The base for files is 666, not 777 — execute is never granted automatically,
   so you must explicitly chmod +x scripts.
   ```
   </details>

7. **What umask yields files `640` and dirs `750`?**
   <details><summary>Solution</summary>

   ```text
   027  (666-027=640, 777-027=750).
   ```
   </details>

8. **Make a umask permanent.**
   <details><summary>Solution</summary>

   ```bash
   # add to ~/.bashrc or ~/.zshrc:
   umask 022
   ```
   </details>

9. **Temporarily relax umask** to share a world-readable file, then restore.
   <details><summary>Solution</summary>

   ```bash
   old=$(umask); umask 022; touch shared.txt; umask "$old"
   ```
   </details>

10. **Predict the mode:** umask `002`, you create a directory. What is it?
    <details><summary>Solution</summary>

    ```text
    775 (rwxrwxr-x). Common on systems using per-user groups for collaboration.
    ```
    </details>
