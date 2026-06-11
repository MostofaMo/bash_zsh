# Practice — Command Substitution

1. **Print today's date** inside a sentence.
   <details><summary>Solution</summary>

   ```bash
   echo "Today is $(date +%F)"
   ```
   </details>

2. **Store the number of files** in the current dir into a variable.
   <details><summary>Solution</summary>

   ```bash
   n=$(ls | wc -l); echo "$n"
   ```
   </details>

3. **Create a directory named with the current timestamp.**
   <details><summary>Solution</summary>

   ```bash
   mkdir "run-$(date +%Y%m%d-%H%M%S)"
   ```
   </details>

4. **Capture your hostname** into a variable.
   <details><summary>Solution</summary>

   ```bash
   host=$(hostname)
   ```
   </details>

5. **Use the modern syntax instead of backticks** — rewrite `` echo `whoami` ``.
   <details><summary>Solution</summary>

   ```bash
   echo "$(whoami)"
   ```
   </details>

6. **Nest two substitutions.**
   <details><summary>Solution</summary>

   ```bash
   echo "files in home: $(ls "$(echo "$HOME")" | wc -l)"
   ```
   </details>

7. **Why quote `"$(cmd)"` usually?**
   <details><summary>Solution</summary>

   ```text
   To preserve the output as a single argument and prevent unwanted word-splitting
   and globbing (especially in Bash). Quote unless you specifically want splitting.
   ```
   </details>

8. **Loop over the first 3 usernames** in `/etc/passwd`.
   <details><summary>Solution</summary>

   ```bash
   for u in $(cut -d: -f1 /etc/passwd | head -3); do echo "$u"; done
   # Zsh: for u in ${(f)"$(cut -d: -f1 /etc/passwd | head -3)"}; do ...; done
   ```
   </details>

9. **Explain the Bash vs Zsh splitting difference** with `for w in $(echo a b c)`.
   <details><summary>Solution</summary>

   ```text
   Bash splits the output on whitespace → 3 iterations. Zsh does not split an
   unquoted $(...) → 1 iteration. Use ${(s: :)...} in Zsh to split.
   ```
   </details>

10. **Split command output by lines safely in both shells.**
    <details><summary>Solution</summary>

    ```bash
    # Portable (works in both): use a while-read loop
    cmd | while IFS= read -r line; do echo "$line"; done
    # Zsh idiom: for line in ${(f)"$(cmd)"}; do ...; done
    ```
    </details>
