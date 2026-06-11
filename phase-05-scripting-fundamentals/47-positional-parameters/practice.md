# Practice — Positional Parameters

1. **Print the first argument** passed to a script.
   <details><summary>Solution</summary>

   ```bash
   echo "$1"
   ```
   </details>

2. **Print how many arguments** were given.
   <details><summary>Solution</summary>

   ```bash
   echo "$#"
   ```
   </details>

3. **Loop over all arguments** safely (spaces preserved).
   <details><summary>Solution</summary>

   ```bash
   for a in "$@"; do echo "$a"; done
   ```
   </details>

4. **Print the script's own name.**
   <details><summary>Solution</summary>

   ```bash
   echo "$0"
   ```
   </details>

5. **Reference the 12th argument.**
   <details><summary>Solution</summary>

   ```bash
   echo "${12}"     # braces required for 2+ digits
   ```
   </details>

6. **Difference between `"$@"` and `"$*"`?**
   <details><summary>Solution</summary>

   ```text
   "$@" expands to each argument as a separate quoted word. "$*" joins them all
   into one string (separated by the first IFS char). Prefer "$@" for loops.
   ```
   </details>

7. **Drop the first argument** and shift the rest down.
   <details><summary>Solution</summary>

   ```bash
   shift
   ```
   </details>

8. **Require at least one argument**, else print usage.
   <details><summary>Solution</summary>

   ```bash
   [ "$#" -ge 1 ] || { echo "usage: $0 <file>"; exit 1; }
   ```
   </details>

9. **Set positional parameters manually** to `x y z`.
   <details><summary>Solution</summary>

   ```bash
   set -- x y z
   echo "$1 $2 $3"
   ```
   </details>

10. **Process all args in a while/shift loop.**
    <details><summary>Solution</summary>

    ```bash
    while [ "$#" -gt 0 ]; do
      echo "handling: $1"
      shift
    done
    ```
    </details>
