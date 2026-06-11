# Practice — Conditional Tests

1. **Test string equality** of `$answer` and `yes`.
   <details><summary>Solution</summary>

   ```bash
   [ "$answer" = "yes" ] && echo match
   ```
   </details>

2. **Test if a string is empty.**
   <details><summary>Solution</summary>

   ```bash
   [ -z "$s" ] && echo empty
   ```
   </details>

3. **Test if a string is non-empty.**
   <details><summary>Solution</summary>

   ```bash
   [ -n "$s" ] && echo "has content"
   ```
   </details>

4. **Test a number is greater than 10.**
   <details><summary>Solution</summary>

   ```bash
   [ "$n" -gt 10 ] && echo big
   ```
   </details>

5. **Use `[[ ]]` to check a value starts with `log`.**
   <details><summary>Solution</summary>

   ```bash
   [[ $f == log* ]] && echo "log file"
   ```
   </details>

6. **Combine two conditions** (between 1 and 100) in one `[[ ]]`.
   <details><summary>Solution</summary>

   ```bash
   [[ $n -ge 1 && $n -le 100 ]] && echo "in range"
   ```
   </details>

7. **Why is `[[ ]]` safer than `[ ]`?**
   <details><summary>Solution</summary>

   ```text
   [[ ]] is a shell keyword: it doesn't word-split or glob its operands, supports
   && || and pattern/regex matching, and is more forgiving with empty variables.
   ```
   </details>

8. **What does `[ ]` actually invoke?**
   <details><summary>Solution</summary>

   ```text
   The `test` command. `[ expr ]` is exactly `test expr` (with a closing ]).
   ```
   </details>

9. **Test that two numbers are NOT equal.**
   <details><summary>Solution</summary>

   ```bash
   [ "$a" -ne "$b" ] && echo "different"
   ```
   </details>

10. **Show the exit status** of a true and a false test.
    <details><summary>Solution</summary>

    ```bash
    [ 1 -eq 1 ]; echo "$?"   # 0
    [ 1 -eq 2 ]; echo "$?"   # 1
    ```
    </details>
