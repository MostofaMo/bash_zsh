# Practice — echo and printf

1. **Print** `Hello, shell`.
   <details><summary>Solution</summary>

   ```bash
   echo "Hello, shell"
   ```
   </details>

2. **Print without a trailing newline.**
   <details><summary>Solution</summary>

   ```bash
   echo -n "stuck"     # then another command continues the line
   printf "stuck"      # printf never adds a newline anyway
   ```
   </details>

3. **Print a tab between two words**, working the same in both shells.
   - *Hint:* portability → `printf`.
   <details><summary>Solution</summary>

   ```bash
   printf 'left\tright\n'   # identical in Bash and Zsh
   ```
   </details>

4. **Why might `echo "a\tb"` differ between shells?**
   <details><summary>Solution</summary>

   ```text
   Zsh interprets \t by default; Bash prints it literally unless you use echo -e.
   ```
   </details>

5. **Print a number formatted to 2 decimals.**
   <details><summary>Solution</summary>

   ```bash
   printf '%.2f\n' 3.14159
   ```
   </details>

6. **Print a right-aligned number in a 6-wide column.**
   <details><summary>Solution</summary>

   ```bash
   printf '%6d\n' 42
   ```
   </details>

7. **Print a 2-column table** of name|age for two people.
   <details><summary>Solution</summary>

   ```bash
   printf '%-8s %3d\n' Sam 30 Lee 25
   ```
   </details>

8. **Print each list item on its own line** using one printf.
   <details><summary>Solution</summary>

   ```bash
   printf '%s\n' apple banana cherry
   ```
   </details>

9. **Print a literal percent sign** with printf.
   <details><summary>Solution</summary>

   ```bash
   printf '100%%\n'    # %% prints a single %
   ```
   </details>

10. **Build a CSV line** from variables `a`, `b`, `c`.
    <details><summary>Solution</summary>

    ```bash
    a=1 b=2 c=3
    printf '%s,%s,%s\n' "$a" "$b" "$c"
    ```
    </details>
