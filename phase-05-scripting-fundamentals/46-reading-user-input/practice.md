# Practice — Reading User Input

1. **Read a line** into a variable `name`.
   <details><summary>Solution</summary>

   ```bash
   read -r name
   ```
   </details>

2. **Prompt and read** a name.
   <details><summary>Solution</summary>

   ```bash
   read -rp "Name: " name      # Bash
   read "name?Name: "          # Zsh
   ```
   </details>

3. **Read a password silently.**
   <details><summary>Solution</summary>

   ```bash
   read -rsp "Password: " pw; echo
   ```
   </details>

4. **Read with a 5-second timeout.**
   <details><summary>Solution</summary>

   ```bash
   read -rt 5 answer || echo "(timed out)"
   ```
   </details>

5. **Why use `read -r`?**
   <details><summary>Solution</summary>

   ```text
   Without -r, backslashes are treated as escape characters, mangling input like
   Windows paths. -r reads the line literally. Almost always use it.
   ```
   </details>

6. **Provide a default** when the user just presses Enter.
   <details><summary>Solution</summary>

   ```bash
   read -rp "Color [blue]: " color
   color=${color:-blue}
   ```
   </details>

7. **Read three fields** (name age city) from one line.
   <details><summary>Solution</summary>

   ```bash
   read -r name age city
   ```
   </details>

8. **Loop through a file line by line.**
   <details><summary>Solution</summary>

   ```bash
   while IFS= read -r line; do echo "$line"; done < file.txt
   ```
   </details>

9. **Confirm a yes/no action.**
   <details><summary>Solution</summary>

   ```bash
   read -rp "Proceed? (y/N) " ans
   [[ $ans == [Yy] ]] && echo "doing it" || echo "cancelled"
   ```
   </details>

10. **Portable prompt** that works in both shells.
    <details><summary>Solution</summary>

    ```bash
    printf 'Name: '; read -r name      # print prompt yourself, then read
    ```
    </details>
