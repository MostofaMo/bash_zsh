# Practice — Associative Arrays

1. **Declare an associative array.**
   <details><summary>Solution</summary>

   ```bash
   declare -A m     # Bash
   typeset -A m     # Zsh
   ```
   </details>

2. **Set a key/value** `m[host]=localhost`.
   <details><summary>Solution</summary>

   ```bash
   m[host]=localhost
   ```
   </details>

3. **Read a value by key.**
   <details><summary>Solution</summary>

   ```bash
   echo "${m[host]}"
   ```
   </details>

4. **Why must you declare it first?**
   <details><summary>Solution</summary>

   ```text
   Without `declare -A`/`typeset -A`, `m[host]=x` is treated as an INDEXED array
   assignment (subscript arithmetic), not a string-keyed map.
   ```
   </details>

5. **List all keys.**
   <details><summary>Solution</summary>

   ```bash
   echo "${!m[@]}"     # Bash
   echo "${(k)m}"      # Zsh
   ```
   </details>

6. **List all values.**
   <details><summary>Solution</summary>

   ```bash
   echo "${m[@]}"      # Bash
   echo "${(v)m}"      # Zsh
   ```
   </details>

7. **Count the entries.**
   <details><summary>Solution</summary>

   ```bash
   echo "${#m[@]}"     # Bash
   echo "${#m}"        # Zsh
   ```
   </details>

8. **Iterate key→value.**
   <details><summary>Solution</summary>

   ```bash
   for k in "${!m[@]}"; do echo "$k=${m[$k]}"; done   # Bash
   for k in ${(k)m};   do echo "$k=$m[$k]"; done      # Zsh
   ```
   </details>

9. **Check whether a key exists.**
   <details><summary>Solution</summary>

   ```bash
   [[ -v m[host] ]] && echo "exists"   # Bash 4.3+ / Zsh
   ```
   </details>

10. **Count word frequencies** from a list.
    <details><summary>Solution</summary>

    ```bash
    declare -A f                      # typeset -A f in Zsh
    for w in a b a a c; do (( f[$w]++ )); done
    # f[a]=3 f[b]=1 f[c]=1
    ```
    </details>
