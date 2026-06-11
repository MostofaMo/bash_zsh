# Practice — String and Numeric Comparisons

1. **Numerically test** if `$a` equals `$b`.
   <details><summary>Solution</summary>

   ```bash
   [ "$a" -eq "$b" ] && echo equal
   ```
   </details>

2. **Numerically test** if `$a` is less than `$b`.
   <details><summary>Solution</summary>

   ```bash
   [ "$a" -lt "$b" ] && echo less
   ```
   </details>

3. **String-test** equality of `$name` and `admin`.
   <details><summary>Solution</summary>

   ```bash
   [ "$name" = "admin" ] && echo "hello admin"
   ```
   </details>

4. **Why is `[ "10" \> "9" ]` false** as a string test?
   <details><summary>Solution</summary>

   ```text
   String comparison is lexical (dictionary order): "10" comes before "9" because
   the first character '1' is less than '9'. Use -gt for numbers.
   ```
   </details>

5. **Test that a variable is NOT empty.**
   <details><summary>Solution</summary>

   ```bash
   [ -n "$v" ] && echo "set"
   ```
   </details>

6. **Match a string against a glob** in `[[ ]]`.
   <details><summary>Solution</summary>

   ```bash
   [[ $file == *.log ]] && echo "log file"
   ```
   </details>

7. **Compare two strings lexically** (which sorts first).
   <details><summary>Solution</summary>

   ```bash
   [[ $a < $b ]] && echo "$a before $b"
   ```
   </details>

8. **Use `(( ))`** to test `$x` is between 1 and 10.
   <details><summary>Solution</summary>

   ```bash
   (( x >= 1 && x <= 10 )) && echo "in range"
   ```
   </details>

9. **Check string inequality.**
   <details><summary>Solution</summary>

   ```bash
   [ "$a" != "$b" ] && echo "different"
   ```
   </details>

10. **Safely compare a possibly-empty numeric variable** (default to 0).
    <details><summary>Solution</summary>

    ```bash
    [ "${count:-0}" -gt 0 ] && echo "positive"
    ```
    </details>
