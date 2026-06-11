# Practice — while Loops

1. **Count from 1 to 5** with a while loop.
   <details><summary>Solution</summary>

   ```bash
   i=1; while (( i <= 5 )); do echo "$i"; (( i++ )); done
   ```
   </details>

2. **Read a file line by line.**
   <details><summary>Solution</summary>

   ```bash
   while IFS= read -r line; do echo "$line"; done < file.txt
   ```
   </details>

3. **Loop forever until a condition**, then break.
   <details><summary>Solution</summary>

   ```bash
   while true; do read -r x; [[ $x == quit ]] && break; echo "$x"; done
   ```
   </details>

4. **Wait until a host responds to ping.**
   <details><summary>Solution</summary>

   ```bash
   while ! ping -c1 example.com &>/dev/null; do sleep 1; done
   echo "up!"
   ```
   </details>

5. **Sum numbers read from input** until EOF.
   <details><summary>Solution</summary>

   ```bash
   s=0; while read -r n; do (( s += n )); done; echo "$s"
   ```
   </details>

6. **Why might a counter be 0 after `cmd | while ...; done` in Bash?**
   <details><summary>Solution</summary>

   ```text
   The piped while loop runs in a subshell, so variables it changes don't survive
   into the parent shell. Use `< <(cmd)` or `shopt -s lastpipe` (Bash); Zsh keeps
   the value because its last pipe stage runs in the current shell.
   ```
   </details>

7. **Fix the subshell issue** in Bash with process substitution.
   <details><summary>Solution</summary>

   ```bash
   count=0
   while read -r _; do (( count++ )); done < <(cmd)
   echo "$count"
   ```
   </details>

8. **Decrement from 10 to 1.**
   <details><summary>Solution</summary>

   ```bash
   i=10; while (( i >= 1 )); do echo "$i"; (( i-- )); done
   ```
   </details>

9. **Retry a command up to 3 times.**
   <details><summary>Solution</summary>

   ```bash
   n=0
   until myflaky || (( ++n >= 3 )); do sleep 1; done
   ```
   </details>

10. **Tail-follow style:** print new lines as they're added (sketch).
    <details><summary>Solution</summary>

    ```bash
    tail -n0 -F app.log | while IFS= read -r line; do echo "NEW: $line"; done
    ```
    </details>
