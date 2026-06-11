# Practice — Zsh Globbing Qualifiers

1. **Enable extended globbing.**
   <details><summary>Solution</summary>

   ```zsh
   setopt extended_glob
   ```
   </details>

2. **List only directories in the current folder.**
   <details><summary>Solution</summary>

   ```zsh
   print -l *(/)
   ```
   </details>

3. **List only regular files (no dirs/symlinks).**
   <details><summary>Solution</summary>

   ```zsh
   print -l *(.)
   ```
   </details>

4. **Find all `.log` files recursively.**
   <details><summary>Solution</summary>

   ```zsh
   print -l **/*.log
   ```
   Bash needs `shopt -s globstar` first.
   </details>

5. **List everything except `*.bak` files.**
   <details><summary>Solution</summary>

   ```zsh
   setopt extended_glob
   print -l ^*.bak
   ```
   </details>

6. **List the 3 largest regular files.**
   <details><summary>Solution</summary>

   ```zsh
   print -l *(.OL[1,3])
   ```
   </details>

7. **List files modified in the last 2 hours.**
   <details><summary>Solution</summary>

   ```zsh
   print -l *(.mh-2)
   ```
   </details>

8. **Include dotfiles in a glob.**
   <details><summary>Solution</summary>

   ```zsh
   print -l *(D)
   ```
   </details>

9. **List files larger than 1MB.**
   <details><summary>Solution</summary>

   ```zsh
   print -l *(.Lm+1)
   ```
   </details>

10. **Make a non-matching glob expand to nothing instead of erroring.**
    <details><summary>Solution</summary>

    ```zsh
    setopt null_glob
    # or per-glob: *(N)
    ```
    </details>
