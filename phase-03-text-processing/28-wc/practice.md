# Practice — wc

1. **Count lines** in `file.txt`.
   <details><summary>Solution</summary>

   ```bash
   wc -l file.txt
   ```
   </details>

2. **Count words** in an essay.
   <details><summary>Solution</summary>

   ```bash
   wc -w essay.txt
   ```
   </details>

3. **Count how many files** are in the current directory.
   <details><summary>Solution</summary>

   ```bash
   ls | wc -l
   ```
   </details>

4. **Count how many lines match** `error` in a log.
   <details><summary>Solution</summary>

   ```bash
   grep -c error app.log
   # or: grep error app.log | wc -l
   ```
   </details>

5. **Why might `wc -l file` and `wc -l < file` differ in output format?**
   <details><summary>Solution</summary>

   ```text
   `wc -l file` prints the count AND the filename; `wc -l < file` reads from
   stdin, so it prints only the number (handy for capturing into a variable).
   ```
   </details>

6. **Capture a line count into a variable.**
   <details><summary>Solution</summary>

   ```bash
   n=$(wc -l < file.txt)
   echo "$n lines"
   ```
   </details>

7. **Count bytes vs characters** of a UTF-8 file.
   <details><summary>Solution</summary>

   ```bash
   wc -c file.txt    # bytes
   wc -m file.txt    # characters (differs when multibyte chars present)
   ```
   </details>

8. **Find the longest line length** in a file.
   <details><summary>Solution</summary>

   ```bash
   wc -L file.txt
   ```
   </details>

9. **Count total lines across all `.log` files** (just the total).
   <details><summary>Solution</summary>

   ```bash
   cat *.log | wc -l
   # or: wc -l *.log | tail -n1
   ```
   </details>

10. **Count non-empty lines** in a file.
    <details><summary>Solution</summary>

    ```bash
    grep -c . file.txt          # lines with at least one character
    # or: grep -cv '^$' file.txt
    ```
    </details>
