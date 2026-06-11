# Practice — Function Arguments and Returns

1. **Print the first argument** a function receives.
   <details><summary>Solution</summary>

   ```bash
   f() { echo "$1"; }
   ```
   </details>

2. **Count the arguments** passed to a function.
   <details><summary>Solution</summary>

   ```bash
   f() { echo "$#"; }
   ```
   </details>

3. **Return success if a number is positive.**
   <details><summary>Solution</summary>

   ```bash
   pos() { (( $1 > 0 )); }
   pos 5 && echo yes
   ```
   </details>

4. **Why can't `return 42` give you the number 42** in a variable?
   <details><summary>Solution</summary>

   ```text
   `return` sets the EXIT STATUS (0–255), read via $?. It isn't a value channel.
   To return data, echo it and capture with v=$(func).
   ```
   </details>

5. **Return the larger of two numbers** as data.
   <details><summary>Solution</summary>

   ```bash
   max() { (( $1 > $2 )) && echo "$1" || echo "$2"; }
   m=$(max 8 3)
   ```
   </details>

6. **Loop over all arguments** inside a function.
   <details><summary>Solution</summary>

   ```bash
   f() { for a in "$@"; do echo "$a"; done; }
   ```
   </details>

7. **Make an argument required**, erroring if missing.
   <details><summary>Solution</summary>

   ```bash
   f() { echo "${1:?need an argument}"; }
   ```
   </details>

8. **Return different codes** for different errors.
   <details><summary>Solution</summary>

   ```bash
   check() { [[ -z $1 ]] && return 2; [[ -f $1 ]] || return 3; return 0; }
   ```
   </details>

9. **Use a function's status in an `if`.**
   <details><summary>Solution</summary>

   ```bash
   if is_even "$n"; then echo even; else echo odd; fi
   ```
   </details>

10. **Write `sum_all`** that adds all its numeric arguments.
    <details><summary>Solution</summary>

    ```bash
    sum_all() { local s=0; for n in "$@"; do (( s += n )); done; echo "$s"; }
    sum_all 1 2 3 4   # 10
    ```
    </details>
