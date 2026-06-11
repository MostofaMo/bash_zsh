# Practice — Process Substitution

1. **Diff the output** of two `ls` commands.
   <details><summary>Solution</summary>

   ```bash
   diff <(ls dir1) <(ls dir2)
   ```
   </details>

2. **Compare two sorted files** without temp files.
   <details><summary>Solution</summary>

   ```bash
   diff <(sort a) <(sort b)
   ```
   </details>

3. **Feed a command's output where a filename is expected.**
   <details><summary>Solution</summary>

   ```bash
   wc -l <(grep error log)
   ```
   </details>

4. **Fix a variable-losing pipe** with process substitution.
   <details><summary>Solution</summary>

   ```bash
   n=0; while read -r _; do (( n++ )); done < <(some_command)
   ```
   </details>

5. **Why does `cmd | while ...` lose variables in Bash but `< <(cmd)` doesn't?**
   <details><summary>Solution</summary>

   ```text
   The pipe runs the while loop in a subshell. With `< <(cmd)` the loop runs in
   the current shell (only cmd is the subprocess), so variables persist.
   ```
   </details>

6. **Write a command's output to a compressor** with `>(...)`.
   <details><summary>Solution</summary>

   ```bash
   ls -l | tee >(gzip > listing.gz) >/dev/null
   ```
   </details>

7. **Find lines in `a` not in `b`.**
   <details><summary>Solution</summary>

   ```bash
   comm -23 <(sort a) <(sort b)
   ```
   </details>

8. **(Zsh) Use `=(cmd)`** to give a tool a real temp file.
   <details><summary>Solution</summary>

   ```bash
   diff =(curl -s url1) =(curl -s url2)   # Zsh: real temp files
   ```
   </details>

9. **Paste two commands' outputs side by side.**
   <details><summary>Solution</summary>

   ```bash
   paste <(seq 1 3) <(seq 4 6)
   ```
   </details>

10. **Is process substitution available in POSIX `sh`?**
    <details><summary>Solution</summary>

    ```text
    No. It's a Bash/Zsh feature. For pure POSIX sh, use temporary files instead.
    ```
    </details>
