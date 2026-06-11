# Practice — Local vs Global Variables

1. **Declare a local variable** inside a function.
   <details><summary>Solution</summary>

   ```bash
   f() { local tmp=5; echo "$tmp"; }
   ```
   </details>

2. **Show that a non-local variable leaks** out of a function.
   <details><summary>Solution</summary>

   ```bash
   leak() { x=hi; }
   leak; echo "$x"    # prints hi — leaked
   ```
   </details>

3. **Protect a global** of the same name with `local`.
   <details><summary>Solution</summary>

   ```bash
   x=outer
   f() { local x=inner; }
   f; echo "$x"       # still 'outer'
   ```
   </details>

4. **Why localize loop counters in functions?**
   <details><summary>Solution</summary>

   ```text
   So a function's `i`/`tmp` don't overwrite a same-named variable in the caller
   or another function, preventing hard-to-find bugs.
   ```
   </details>

5. **Make a counter function** that doesn't clobber a global `count`.
   <details><summary>Solution</summary>

   ```bash
   tally() { local count=0; for _ in "$@"; do (( count++ )); done; echo "$count"; }
   ```
   </details>

6. **Declare multiple locals** on one line.
   <details><summary>Solution</summary>

   ```bash
   f() { local a=1 b=2 c; ... }
   ```
   </details>

7. **Can a called function read the caller's local?** (yes — demonstrate)
   <details><summary>Solution</summary>

   ```bash
   outer() { local msg=hi; inner; }
   inner() { echo "$msg"; }     # dynamic scope: prints hi
   outer
   ```
   </details>

8. **Use `local` with command substitution** safely.
   <details><summary>Solution</summary>

   ```bash
   f() { local d; d=$(date +%F); echo "$d"; }
   # Tip: declare and assign on separate lines so $? reflects the command.
   ```
   </details>

9. **Zsh: localize with `typeset`.**
   <details><summary>Solution</summary>

   ```bash
   f() { typeset tmp=42; echo "$tmp"; }   # local to the function in Zsh
   ```
   </details>

10. **Spot the bug:** `f(){ for i in 1 2 3; do g; done; }; g(){ for i in a b; do :; done; }`
    <details><summary>Solution</summary>

    ```text
    Both loops use a global `i`. g()'s loop overwrites f()'s `i`, breaking f's
    iteration. Fix: declare `local i` in both functions.
    ```
    </details>
