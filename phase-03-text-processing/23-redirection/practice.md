# Practice — Redirection

1. **Save `ls` output** to `files.txt`.
   <details><summary>Solution</summary>

   ```bash
   ls > files.txt
   ```
   </details>

2. **Append a line** to an existing log.
   <details><summary>Solution</summary>

   ```bash
   echo "another entry" >> app.log
   ```
   </details>

3. **Feed a file as input** to `sort`.
   <details><summary>Solution</summary>

   ```bash
   sort < names.txt
   ```
   </details>

4. **Capture only error messages** from a command.
   <details><summary>Solution</summary>

   ```bash
   somecmd 2> errors.txt
   ```
   </details>

5. **Send both output and errors** to one file.
   <details><summary>Solution</summary>

   ```bash
   somecmd > all.txt 2>&1
   # or: somecmd &> all.txt
   ```
   </details>

6. **Silence a command completely** (discard all output).
   <details><summary>Solution</summary>

   ```bash
   somecmd > /dev/null 2>&1
   ```
   </details>

7. **Silence only errors**, keep normal output on screen.
   <details><summary>Solution</summary>

   ```bash
   somecmd 2>/dev/null
   ```
   </details>

8. **Why does `2>&1` order matter** in `cmd 2>&1 > file`?
   <details><summary>Solution</summary>

   ```text
   Redirections apply left to right. `cmd 2>&1 > file` sends stderr to the
   terminal (where stdout currently points) THEN moves stdout to the file.
   To capture both, write `cmd > file 2>&1`.
   ```
   </details>

9. **(Zsh) Write one output to two files at once.**
   <details><summary>Solution</summary>

   ```bash
   echo hi > a.txt > b.txt    # MULTIOS; in Bash use: echo hi | tee a.txt b.txt
   ```
   </details>

10. **Prevent `>` from overwriting** an existing file.
    <details><summary>Solution</summary>

    ```bash
    set -o noclobber
    echo x > existing.txt      # refused
    echo x >| existing.txt     # force overwrite when you really mean it
    ```
    </details>
