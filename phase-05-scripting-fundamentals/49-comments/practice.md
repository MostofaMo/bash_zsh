# Practice — Comments

1. **Add a full-line comment** above a command.
   <details><summary>Solution</summary>

   ```bash
   # Back up the database before migration
   ./backup.sh
   ```
   </details>

2. **Add a trailing comment** to a line.
   <details><summary>Solution</summary>

   ```bash
   rm -rf tmp/   # clear scratch space
   ```
   </details>

3. **Comment out a line** to disable it.
   <details><summary>Solution</summary>

   ```bash
   # echo "debug output"
   ```
   </details>

4. **Will `echo "a#b"` print the `#`?** Why?
   <details><summary>Solution</summary>

   ```text
   Yes — the # is inside quotes (and mid-word), so it's literal, not a comment.
   Output: a#b
   ```
   </details>

5. **Write a block comment** spanning several lines.
   <details><summary>Solution</summary>

   ```bash
   : <<'NOTE'
   These lines
   are all ignored.
   NOTE
   ```
   </details>

6. **What is special about the first-line `#!...`?**
   <details><summary>Solution</summary>

   ```text
   It's the shebang — a comment to the shell but a directive to the OS choosing
   the interpreter when the script is run directly.
   ```
   </details>

7. **Document a function's purpose** with a comment.
   <details><summary>Solution</summary>

   ```bash
   # greet NAME — print a greeting for NAME
   greet() { echo "Hi $1"; }
   ```
   </details>

8. **Temporarily disable a block** of three commands.
   <details><summary>Solution</summary>

   ```bash
   : <<'OFF'
   step1
   step2
   step3
   OFF
   ```
   </details>

9. **Why comment "why" not "what"?**
   <details><summary>Solution</summary>

   ```text
   The code already shows WHAT it does; the WHY (intent, constraints, gotchas)
   is the information that isn't obvious from reading the code.
   ```
   </details>

10. **Add a usage header** comment to a script.
    <details><summary>Solution</summary>

    ```bash
    #!/usr/bin/env bash
    # backup.sh — archive a directory to /backups
    # Usage: backup.sh <directory>
    ```
    </details>
