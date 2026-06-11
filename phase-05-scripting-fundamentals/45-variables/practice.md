# Practice — Variables

1. **Assign** `city=Berlin` and print it.
   <details><summary>Solution</summary>

   ```bash
   city=Berlin
   echo "$city"
   ```
   </details>

2. **What's wrong with `count = 5`?**
   <details><summary>Solution</summary>

   ```text
   Spaces around = are invalid for assignment; the shell reads it as the command
   `count` with args `=` and `5`. Use count=5 (no spaces).
   ```
   </details>

3. **Concatenate** a variable with text using braces: `${name}_backup`.
   <details><summary>Solution</summary>

   ```bash
   name=db
   echo "${name}_backup"
   ```
   </details>

4. **Provide a default** if `EDITOR` is unset.
   <details><summary>Solution</summary>

   ```bash
   echo "${EDITOR:-nano}"
   ```
   </details>

5. **Make a variable read-only.**
   <details><summary>Solution</summary>

   ```bash
   readonly MAX=100
   ```
   </details>

6. **Delete a variable.**
   <details><summary>Solution</summary>

   ```bash
   unset MAX
   ```
   </details>

7. **Increment a numeric variable** by 1.
   <details><summary>Solution</summary>

   ```bash
   n=5; n=$((n + 1)); echo "$n"
   ```
   </details>

8. **Uppercase a variable's value.**
   <details><summary>Solution</summary>

   ```bash
   s=hello
   echo "${s^^}"     # Bash
   echo "${s:u}"     # Zsh
   ```
   </details>

9. **Store today's date** in a variable and use it in a filename.
   <details><summary>Solution</summary>

   ```bash
   today=$(date +%F)
   touch "backup-$today.tar"
   ```
   </details>

10. **Error out if a required variable is unset** using `${var:?msg}`.
    <details><summary>Solution</summary>

    ```bash
    : "${API_KEY:?API_KEY must be set}"   # aborts with the message if unset
    ```
    </details>
