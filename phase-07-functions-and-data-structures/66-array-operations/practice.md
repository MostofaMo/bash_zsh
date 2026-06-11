# Practice — Array Operations

1. **Get the length** of an array.
   <details><summary>Solution</summary>

   ```bash
   echo "${#arr[@]}"
   ```
   </details>

2. **Append two elements** at once.
   <details><summary>Solution</summary>

   ```bash
   arr+=(x y)
   ```
   </details>

3. **Slice** 3 elements starting from the 2nd.
   <details><summary>Solution</summary>

   ```bash
   echo "${arr[@]:1:3}"   # Bash (offset 1)
   echo "${arr[2,4]}"     # Zsh (1-based inclusive)
   ```
   </details>

4. **Join the array** with commas.
   <details><summary>Solution</summary>

   ```bash
   ( IFS=,; echo "${arr[*]}" )    # Bash
   echo "${(j:,:)arr}"            # Zsh
   ```
   </details>

5. **Split** `a:b:c` into an array on `:`.
   <details><summary>Solution</summary>

   ```bash
   IFS=: read -ra parts <<< "a:b:c"   # Bash
   parts=(${(s.:.)"a:b:c"})            # Zsh
   ```
   </details>

6. **Remove the first element** and re-pack.
   <details><summary>Solution</summary>

   ```bash
   unset 'arr[0]'; arr=("${arr[@]}")   # Bash
   shift arr                            # Zsh (removes first)
   ```
   </details>

7. **Iterate safely** over elements that may contain spaces.
   <details><summary>Solution</summary>

   ```bash
   for e in "${arr[@]}"; do echo "[$e]"; done
   ```
   </details>

8. **Check if an array is empty.**
   <details><summary>Solution</summary>

   ```bash
   (( ${#arr[@]} == 0 )) && echo "empty"
   ```
   </details>

9. **Find whether a value exists** in the array.
   <details><summary>Solution</summary>

   ```bash
   printf '%s\n' "${arr[@]}" | grep -qx "needle" && echo found
   ```
   </details>

10. **Build an array of all `.txt` files** then count them.
    <details><summary>Solution</summary>

    ```bash
    shopt -s nullglob; files=(*.txt)    # Bash
    # Zsh: files=(*.txt(N))
    echo "${#files[@]} text files"
    ```
    </details>
