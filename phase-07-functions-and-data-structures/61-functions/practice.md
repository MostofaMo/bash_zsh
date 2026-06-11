# Practice — Functions

1. **Define a function** that prints "hello".
   <details><summary>Solution</summary>

   ```bash
   hello() { echo hello; }
   hello
   ```
   </details>

2. **Define and call** a function that greets a name argument.
   <details><summary>Solution</summary>

   ```bash
   greet() { echo "Hi $1"; }
   greet Sam
   ```
   </details>

3. **Capture a function's output** into a variable.
   <details><summary>Solution</summary>

   ```bash
   now() { date +%F; }
   today=$(now)
   ```
   </details>

4. **Why must a function be defined before it's used?**
   <details><summary>Solution</summary>

   ```text
   The shell reads top to bottom; calling a name it hasn't seen yet is "command
   not found". Define functions before the code that calls them.
   ```
   </details>

5. **Write a function that adds two numbers.**
   <details><summary>Solution</summary>

   ```bash
   add() { echo $(( $1 + $2 )); }
   add 3 4
   ```
   </details>

6. **Have one function call another.**
   <details><summary>Solution</summary>

   ```bash
   line() { echo "----"; }
   header() { line; echo "TITLE"; line; }
   header
   ```
   </details>

7. **Use the `function` keyword** form.
   <details><summary>Solution</summary>

   ```bash
   function greet { echo "hi $1"; }
   ```
   </details>

8. **List currently defined functions.**
   <details><summary>Solution</summary>

   ```bash
   declare -F     # Bash
   print -l ${(k)functions}   # Zsh
   ```
   </details>

9. **Remove a function definition.**
   <details><summary>Solution</summary>

   ```bash
   unset -f greet
   ```
   </details>

10. **Write a reusable `log` function** that timestamps messages.
    <details><summary>Solution</summary>

    ```bash
    log() { echo "[$(date +%T)] $*"; }
    log "starting up"
    ```
    </details>
