# Practice — Hard and Symbolic Links

1. **Create a symlink** `latest` pointing to `release-2026.txt`.
   <details><summary>Solution</summary>

   ```bash
   ln -s release-2026.txt latest
   ```
   </details>

2. **Show where a symlink points.**
   <details><summary>Solution</summary>

   ```bash
   readlink latest
   # or: ls -l latest
   ```
   </details>

3. **Create a hard link** to `data.bin` called `data-alias`.
   <details><summary>Solution</summary>

   ```bash
   ln data.bin data-alias
   ```
   </details>

4. **Prove two hard links share data** using inode numbers.
   <details><summary>Solution</summary>

   ```bash
   ls -li data.bin data-alias   # identical inode = same file data
   ```
   </details>

5. **Difference between hard and symbolic links** in one sentence.
   <details><summary>Solution</summary>

   ```text
   A hard link is another real name for the same data; a symlink is a small file
   that merely stores the path to a target (and can break if the target moves).
   ```
   </details>

6. **What happens to a symlink if its target is deleted?**
   <details><summary>Solution</summary>

   ```text
   It becomes a dangling/broken link — reading it fails with "No such file".
   ```
   </details>

7. **Symlink a directory** `~/projects/site` to `~/site`.
   <details><summary>Solution</summary>

   ```bash
   ln -s ~/projects/site ~/site   # only symlinks can target directories
   ```
   </details>

8. **Find all broken symlinks** under the current directory.
   <details><summary>Solution</summary>

   ```bash
   find . -xtype l        # -xtype l matches dangling symlinks
   ```
   </details>

9. **Update a symlink** to point somewhere new (atomically replace).
   <details><summary>Solution</summary>

   ```bash
   ln -sfn new-target latest   # -f force, -n don't deref existing dir-symlink
   ```
   </details>

10. **List only symlinks** in a directory.
    <details><summary>Solution</summary>

    ```bash
    ls -l | grep '^l'      # works in both
    # Zsh shortcut: ls -l *(@)
    ```
    </details>
