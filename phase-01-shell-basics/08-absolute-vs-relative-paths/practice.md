# Practice — Absolute vs Relative Paths

1. **Classify these:** `/usr/bin`, `docs/report.txt`, `../images`, `~/notes`.
   <details><summary>Solution</summary>

   ```text
   /usr/bin      → absolute (starts with /)
   docs/report   → relative
   ../images     → relative (goes up first)
   ~/notes       → absolute shortcut (~ = home)
   ```
   </details>

2. **Write the absolute path** to a file `todo.txt` in your home directory.
   <details><summary>Solution</summary>

   ```bash
   echo "$HOME/todo.txt"     # e.g. /home/moo/todo.txt
   # or use the shortcut:  ~/todo.txt
   ```
   </details>

3. **From `/etc`, read `hostname` using a relative path.**
   <details><summary>Solution</summary>

   ```bash
   cd /etc
   cat hostname
   ```
   </details>

4. **Same file, absolute path.**
   <details><summary>Solution</summary>

   ```bash
   cat /etc/hostname
   ```
   </details>

5. **Use `..`** to reference a file one directory above you called `notes.md`.
   <details><summary>Solution</summary>

   ```bash
   cat ../notes.md
   ```
   </details>

6. **Convert a relative path to absolute.**
   - *Hint:* `realpath`.
   <details><summary>Solution</summary>

   ```bash
   realpath ./somefile
   ```
   </details>

7. **What does `./script.sh` mean and why the `./`?**
   <details><summary>Solution</summary>

   ```text
   "Run script.sh in the current directory." The ./ is required because the
   shell does not search the current directory for programs by default.
   ```
   </details>

8. **Expand `~` manually:** print the absolute path that `~` stands for.
   <details><summary>Solution</summary>

   ```bash
   echo ~          # prints your home dir
   echo "$HOME"    # same value
   ```
   </details>

9. **Build a path that goes up two levels then into `logs`.**
   <details><summary>Solution</summary>

   ```bash
   cd ../../logs    # or reference: ../../logs/app.log
   ```
   </details>

10. **Why prefer absolute paths in scripts?**
    <details><summary>Solution</summary>

    ```text
    A script may be run from any directory. Absolute paths (or paths anchored to
    the script's own location) avoid "file not found" caused by an unexpected
    current directory.
    ```
    </details>
