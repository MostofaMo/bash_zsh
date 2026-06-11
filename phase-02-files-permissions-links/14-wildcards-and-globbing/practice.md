# Practice — Wildcards and Globbing

1. **List every `.log` file** in the current folder.
   <details><summary>Solution</summary>

   ```bash
   ls *.log
   ```
   </details>

2. **List files named `data1`..`data9`** (single digit).
   <details><summary>Solution</summary>

   ```bash
   ls data[0-9]
   ```
   </details>

3. **Match files with exactly 3-character names + `.txt`** (e.g. `abc.txt`).
   <details><summary>Solution</summary>

   ```bash
   ls ???.txt
   ```
   </details>

4. **List `.jpg` and `.png` files** in one command.
   <details><summary>Solution</summary>

   ```bash
   ls *.{jpg,png}
   ```
   </details>

5. **List files starting with a capital letter.**
   <details><summary>Solution</summary>

   ```bash
   ls [A-Z]*
   ```
   </details>

6. **List files NOT starting with a digit.**
   <details><summary>Solution</summary>

   ```bash
   ls [!0-9]*     # or [^0-9]*
   ```
   </details>

7. **Recursively list all `.txt` under the current tree.**
   <details><summary>Solution</summary>

   ```bash
   # Bash:
   shopt -s globstar; ls **/*.txt
   # Zsh (works immediately):
   ls **/*.txt
   ```
   </details>

8. **Make a non-matching glob disappear** instead of erroring/staying literal.
   <details><summary>Solution</summary>

   ```bash
   shopt -s nullglob   # Bash
   setopt NULL_GLOB    # Zsh
   ```
   </details>

9. **(Zsh) List only directories** in the current folder using a qualifier.
   <details><summary>Solution</summary>

   ```bash
   ls -d *(/)     # Zsh glob qualifier for directories
   ```
   </details>

10. **(Zsh) List only the single newest file.**
    <details><summary>Solution</summary>

    ```bash
    ls *(.om[1])   # regular files, ordered by mtime, take the 1st
    ```
    </details>
