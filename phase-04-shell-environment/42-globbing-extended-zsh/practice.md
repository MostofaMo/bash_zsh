# Practice — Extended Globbing

1. **(Bash) Enable extended globbing.**
   <details><summary>Solution</summary>

   ```bash
   shopt -s extglob
   ```
   </details>

2. **(Bash) List everything except `.bak` files.**
   <details><summary>Solution</summary>

   ```bash
   shopt -s extglob
   ls !(*.bak)
   ```
   </details>

3. **(Bash) Match `.jpg` or `.png`** with one extglob pattern.
   <details><summary>Solution</summary>

   ```bash
   ls @(*.jpg|*.png)
   ```
   </details>

4. **Recursively list all `.txt`** files in both shells.
   <details><summary>Solution</summary>

   ```bash
   shopt -s globstar; ls **/*.txt   # Bash
   ls **/*.txt                      # Zsh (built in)
   ```
   </details>

5. **(Zsh) List regular files only** in the current directory.
   <details><summary>Solution</summary>

   ```bash
   ls *(.)
   ```
   </details>

6. **(Zsh) List directories only.**
   <details><summary>Solution</summary>

   ```bash
   ls -d *(/)
   ```
   </details>

7. **(Zsh) List files larger than 1 MB** anywhere below the current dir.
   <details><summary>Solution</summary>

   ```bash
   ls **/*(.Lm+1)
   ```
   </details>

8. **(Zsh) List the 3 most recently modified files.**
   <details><summary>Solution</summary>

   ```bash
   ls *(.om[1,3])
   ```
   </details>

9. **(Zsh) Everything except `.bak`** using negation.
   <details><summary>Solution</summary>

   ```bash
   setopt extended_glob
   ls *~*.bak
   ```
   </details>

10. **When would you reach for Zsh globbing instead of `find`?**
    <details><summary>Solution</summary>

    ```text
    When selecting files by type/size/age/recency in one concise pattern — e.g.
    `ls **/*(.Lm+10mh-24)` (files >10MB modified in last 24h) replaces a longer
    find expression. Bash would still use find for these.
    ```
    </details>
