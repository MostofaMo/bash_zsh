# Practice — Tilde and Brace Expansion

1. **Print your home directory** using `~`.
   <details><summary>Solution</summary>

   ```bash
   echo ~
   ```
   </details>

2. **List your `Downloads` folder** with a tilde path.
   <details><summary>Solution</summary>

   ```bash
   ls ~/Downloads
   ```
   </details>

3. **Generate** `a b c` with braces.
   <details><summary>Solution</summary>

   ```bash
   echo {a,b,c}
   ```
   </details>

4. **Generate the numbers 1 to 10.**
   <details><summary>Solution</summary>

   ```bash
   echo {1..10}
   ```
   </details>

5. **Generate even numbers 0 to 20.**
   <details><summary>Solution</summary>

   ```bash
   echo {0..20..2}
   ```
   </details>

6. **Create files** `log01.txt` … `log05.txt` (zero-padded).
   <details><summary>Solution</summary>

   ```bash
   touch log{01..05}.txt
   ```
   </details>

7. **Make a project tree** `app/{src,tests,docs}` in one command.
   <details><summary>Solution</summary>

   ```bash
   mkdir -p app/{src,tests,docs}
   ```
   </details>

8. **Create `report.md`, `report.pdf`, `report.txt`** at once.
   <details><summary>Solution</summary>

   ```bash
   touch report.{md,pdf,txt}
   ```
   </details>

9. **Difference between brace expansion and globbing?**
   <details><summary>Solution</summary>

   ```text
   Brace expansion generates text regardless of what exists on disk; globbing
   (* ?) expands to actually-existing filenames. Braces happen first.
   ```
   </details>

10. **Use nested braces** to make `a1 a2 b1 b2`.
    <details><summary>Solution</summary>

    ```bash
    echo {a,b}{1,2}
    ```
    </details>
