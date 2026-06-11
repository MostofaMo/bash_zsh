# Practice — grep

1. **Find lines containing `error`** in `app.log`.
   <details><summary>Solution</summary>

   ```bash
   grep error app.log
   ```
   </details>

2. **Case-insensitive** search for `error`.
   <details><summary>Solution</summary>

   ```bash
   grep -i error app.log
   ```
   </details>

3. **Show line numbers** with matches.
   <details><summary>Solution</summary>

   ```bash
   grep -n error app.log
   ```
   </details>

4. **Count** how many lines match.
   <details><summary>Solution</summary>

   ```bash
   grep -c error app.log
   ```
   </details>

5. **Invert:** show lines that do NOT contain `debug`.
   <details><summary>Solution</summary>

   ```bash
   grep -v debug app.log
   ```
   </details>

6. **Drop blank lines and comments** from a config.
   <details><summary>Solution</summary>

   ```bash
   grep -vE '^\s*(#|$)' config.conf
   ```
   </details>

7. **Recursively search** a source tree for `TODO`, with filenames+lines.
   <details><summary>Solution</summary>

   ```bash
   grep -rn TODO src/
   ```
   </details>

8. **List only the filenames** that contain `password`.
   <details><summary>Solution</summary>

   ```bash
   grep -rl password .
   ```
   </details>

9. **Extract all numbers** from a file (just the matches).
   <details><summary>Solution</summary>

   ```bash
   grep -Eo '[0-9]+' data.txt
   ```
   </details>

10. **Match a whole word** `cat` (not `category` or `concatenate`).
    <details><summary>Solution</summary>

    ```bash
    grep -w cat file.txt
    ```
    </details>
