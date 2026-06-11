# Practice — Regular Expressions

1. **Match lines starting with `#`.**
   <details><summary>Solution</summary>

   ```bash
   grep '^#' file
   ```
   </details>

2. **Match lines ending with `;`.**
   <details><summary>Solution</summary>

   ```bash
   grep ';$' file
   ```
   </details>

3. **Match exactly 3 digits.**
   <details><summary>Solution</summary>

   ```bash
   grep -E '[0-9]{3}' file
   ```
   </details>

4. **Match an ISO date** at the start of a line.
   <details><summary>Solution</summary>

   ```bash
   grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}' file
   ```
   </details>

5. **Match `gray` or `grey`** with one pattern.
   <details><summary>Solution</summary>

   ```bash
   grep -E 'gr(a|e)y' file      # or: grep -E 'gre?y'  ... use gr[ae]y
   grep -E 'gr[ae]y' file
   ```
   </details>

6. **Match blank OR comment lines.**
   <details><summary>Solution</summary>

   ```bash
   grep -E '^\s*($|#)' file
   ```
   </details>

7. **Extract all email addresses** from a file.
   <details><summary>Solution</summary>

   ```bash
   grep -Eo '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]+' file
   ```
   </details>

8. **Replace one-or-more spaces** with a single comma.
   <details><summary>Solution</summary>

   ```bash
   sed -E 's/ +/,/g' file
   ```
   </details>

9. **Validate a string is all digits** in the shell.
   <details><summary>Solution</summary>

   ```bash
   s="12345"
   [[ "$s" =~ ^[0-9]+$ ]] && echo "all digits"   # works in Bash and Zsh
   ```
   </details>

10. **Capture year and month** from a date string into variables.
    <details><summary>Solution</summary>

    ```bash
    # Bash:
    [[ "2026-06" =~ ^([0-9]{4})-([0-9]{2}) ]]; echo "${BASH_REMATCH[1]} ${BASH_REMATCH[2]}"
    # Zsh:
    [[ "2026-06" =~ '^([0-9]{4})-([0-9]{2})' ]]; echo "$match[1] $match[2]"
    ```
    </details>
