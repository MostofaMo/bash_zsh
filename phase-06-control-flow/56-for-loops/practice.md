# Practice — for Loops

1. **Loop over** `apple banana cherry`.
   <details><summary>Solution</summary>

   ```bash
   for f in apple banana cherry; do echo "$f"; done
   ```
   </details>

2. **Loop over all `.txt` files** and print each name.
   <details><summary>Solution</summary>

   ```bash
   for f in *.txt; do echo "$f"; done
   ```
   </details>

3. **Print numbers 1 to 10.**
   <details><summary>Solution</summary>

   ```bash
   for i in {1..10}; do echo "$i"; done
   ```
   </details>

4. **Count down from 5 to 1** with a C-style loop.
   <details><summary>Solution</summary>

   ```bash
   for (( i=5; i>=1; i-- )); do echo "$i"; done
   ```
   </details>

5. **Loop over script arguments** safely.
   <details><summary>Solution</summary>

   ```bash
   for a in "$@"; do echo "$a"; done
   ```
   </details>

6. **Rename every `.txt` to `.bak`.**
   <details><summary>Solution</summary>

   ```bash
   for f in *.txt; do mv -- "$f" "${f%.txt}.bak"; done
   ```
   </details>

7. **Loop in steps of 2** from 0 to 10.
   <details><summary>Solution</summary>

   ```bash
   for i in {0..10..2}; do echo "$i"; done
   ```
   </details>

8. **Sum the numbers 1..100.**
   <details><summary>Solution</summary>

   ```bash
   s=0; for i in {1..100}; do (( s += i )); done; echo "$s"   # 5050
   ```
   </details>

9. **Handle an empty glob gracefully.**
   <details><summary>Solution</summary>

   ```bash
   shopt -s nullglob          # Bash
   # setopt null_glob         # Zsh
   for f in *.none; do echo "$f"; done   # simply runs zero times
   ```
   </details>

10. **Loop over the lines of a file** (robust idiom).
    <details><summary>Solution</summary>

    ```bash
    while IFS= read -r line; do echo "$line"; done < file.txt
    ```
    </details>
