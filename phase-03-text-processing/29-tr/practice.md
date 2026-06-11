# Practice — tr

1. **Uppercase** the word `linux`.
   <details><summary>Solution</summary>

   ```bash
   echo linux | tr 'a-z' 'A-Z'
   ```
   </details>

2. **Lowercase** `HELLO`.
   <details><summary>Solution</summary>

   ```bash
   echo HELLO | tr 'A-Z' 'a-z'
   ```
   </details>

3. **Turn a comma list into one item per line.**
   <details><summary>Solution</summary>

   ```bash
   echo "a,b,c" | tr ',' '\n'
   ```
   </details>

4. **Delete all spaces** from a string.
   <details><summary>Solution</summary>

   ```bash
   echo "h e l l o" | tr -d ' '
   ```
   </details>

5. **Remove all digits** from text.
   <details><summary>Solution</summary>

   ```bash
   echo "abc123def" | tr -d '0-9'
   ```
   </details>

6. **Collapse multiple spaces** into one.
   <details><summary>Solution</summary>

   ```bash
   echo "a    b     c" | tr -s ' '
   ```
   </details>

7. **Convert tabs to commas.**
   <details><summary>Solution</summary>

   ```bash
   printf 'a\tb\tc\n' | tr '\t' ','
   ```
   </details>

8. **Keep only alphanumeric characters and newlines.**
   <details><summary>Solution</summary>

   ```bash
   tr -cd '[:alnum:]\n' < messy.txt
   ```
   </details>

9. **Count words** by translating spaces to newlines, then `wc -l`.
   <details><summary>Solution</summary>

   ```bash
   echo "the quick brown fox" | tr ' ' '\n' | wc -l
   ```
   </details>

10. **(Zsh) Uppercase without `tr`** using parameter expansion.
    <details><summary>Solution</summary>

    ```bash
    v="hello"; echo "${v:u}"   # Zsh-only; Bash 4+ uses ${v^^}
    ```
    </details>
