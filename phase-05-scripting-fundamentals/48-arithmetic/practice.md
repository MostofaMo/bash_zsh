# Practice — Arithmetic

1. **Compute** `7 + 8`.
   <details><summary>Solution</summary>

   ```bash
   echo $(( 7 + 8 ))
   ```
   </details>

2. **Compute** `100 / 7` (integer).
   <details><summary>Solution</summary>

   ```bash
   echo $(( 100 / 7 ))     # 14
   ```
   </details>

3. **Get the remainder** of `100 / 7`.
   <details><summary>Solution</summary>

   ```bash
   echo $(( 100 % 7 ))     # 2
   ```
   </details>

4. **Increment a counter** variable by 1.
   <details><summary>Solution</summary>

   ```bash
   n=0; (( n++ )); echo "$n"
   ```
   </details>

5. **Compute 2 to the 16th power.**
   <details><summary>Solution</summary>

   ```bash
   echo $(( 2 ** 16 ))     # 65536
   ```
   </details>

6. **Test if a number is even** using modulo.
   <details><summary>Solution</summary>

   ```bash
   n=8
   (( n % 2 == 0 )) && echo "even" || echo "odd"
   ```
   </details>

7. **Loop from 1 to 5** with a C-style for loop.
   <details><summary>Solution</summary>

   ```bash
   for (( i = 1; i <= 5; i++ )); do echo "$i"; done
   ```
   </details>

8. **Compute `10 / 3` with 2 decimals** (Bash way).
   <details><summary>Solution</summary>

   ```bash
   echo "scale=2; 10/3" | bc
   # or: awk 'BEGIN { printf "%.2f\n", 10/3 }'
   ```
   </details>

9. **Do the same in Zsh natively.**
   <details><summary>Solution</summary>

   ```bash
   typeset -F 2 r; (( r = 10.0 / 3 )); echo "$r"
   # or simply: echo $(( 10.0 / 3 ))
   ```
   </details>

10. **Calculate a percentage:** what % is 45 of 60?
    <details><summary>Solution</summary>

    ```bash
    echo $(( 45 * 100 / 60 ))%        # 75% (integer)
    awk 'BEGIN { printf "%.1f%%\n", 45/60*100 }'   # 75.0%
    ```
    </details>
