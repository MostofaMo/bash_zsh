# Practice — Command Chaining

1. **Run two commands** unconditionally on one line.
   <details><summary>Solution</summary>

   ```bash
   echo one ; echo two
   ```
   </details>

2. **`cd` into a dir only if `mkdir` succeeds.**
   <details><summary>Solution</summary>

   ```bash
   mkdir build && cd build
   ```
   </details>

3. **Print an error only if a command fails.**
   <details><summary>Solution</summary>

   ```bash
   somecmd || echo "command failed"
   ```
   </details>

4. **Write an if/else** with `&&`/`||`: print "up" or "down" after a ping.
   <details><summary>Solution</summary>

   ```bash
   ping -c1 example.com >/dev/null 2>&1 && echo up || echo down
   ```
   </details>

5. **Chain a build pipeline** that stops at the first failure.
   <details><summary>Solution</summary>

   ```bash
   make && make test && make install
   ```
   </details>

6. **Group two echoes' output** into one file.
   <details><summary>Solution</summary>

   ```bash
   { echo a; echo b; } > out.txt
   ```
   </details>

7. **Use a subshell** so a `cd` doesn't change your current directory.
   <details><summary>Solution</summary>

   ```bash
   (cd /var/log && ls)
   # after this, you're still where you started
   ```
   </details>

8. **What's the gotcha** in `a && b || c`?
   <details><summary>Solution</summary>

   ```text
   c runs if EITHER a fails OR b fails. If b can fail legitimately, c may run
   unexpectedly. For true if/else, prefer an `if a; then b; else c; fi`.
   ```
   </details>

9. **Difference between `{ }` and `( )` grouping?**
   <details><summary>Solution</summary>

   ```text
   { } runs in the current shell (changes persist); ( ) runs in a subshell
   (variable/dir changes are discarded when it ends).
   ```
   </details>

10. **Only delete a file if a backup succeeds.**
    <details><summary>Solution</summary>

    ```bash
    cp important.txt /backup/ && rm important.txt
    ```
    </details>
