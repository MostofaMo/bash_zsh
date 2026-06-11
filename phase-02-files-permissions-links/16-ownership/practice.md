# Practice — Ownership

1. **Find out your own user and groups.**
   <details><summary>Solution</summary>

   ```bash
   id
   groups
   ```
   </details>

2. **Show the owner and group of a file.**
   <details><summary>Solution</summary>

   ```bash
   ls -l file.txt
   # or precisely: stat -c '%U:%G' file.txt
   ```
   </details>

3. **Change a file's owner to `alice`** (note: needs privileges).
   <details><summary>Solution</summary>

   ```bash
   sudo chown alice file.txt
   ```
   </details>

4. **Change owner AND group** to `alice:staff`.
   <details><summary>Solution</summary>

   ```bash
   sudo chown alice:staff file.txt
   ```
   </details>

5. **Change only the group** to `developers`.
   <details><summary>Solution</summary>

   ```bash
   sudo chgrp developers file.txt
   ```
   </details>

6. **Recursively give a whole project to `web:web`.**
   <details><summary>Solution</summary>

   ```bash
   sudo chown -R web:web /var/www/project
   ```
   </details>

7. **Why might a file you created with `sudo` be uneditable later?**
   <details><summary>Solution</summary>

   ```text
   It's owned by root. As a normal user you lack write permission, so you must
   either sudo to edit, or chown it back to yourself.
   ```
   </details>

8. **Fix a root-owned file back to yourself.**
   <details><summary>Solution</summary>

   ```bash
   sudo chown "$USER:$USER" file.txt
   ```
   </details>

9. **Check which group a file belongs to** with `stat`.
   <details><summary>Solution</summary>

   ```bash
   stat -c '%G' file.txt
   ```
   </details>

10. **Copy a file preserving its owner, group, and timestamps.**
    - *Hint:* `cp -p` / `cp -a`.
    <details><summary>Solution</summary>

    ```bash
    sudo cp -a source.txt dest.txt   # -a preserves ownership, perms, times
    ```
    </details>
