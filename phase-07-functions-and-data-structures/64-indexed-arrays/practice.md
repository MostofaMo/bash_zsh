# Practice — Indexed Arrays

1. **Create an array** of three colors.
   <details><summary>Solution</summary>

   ```bash
   colors=(red green blue)
   ```
   </details>

2. **Print the first element** (mind the index!).
   <details><summary>Solution</summary>

   ```bash
   echo "${colors[0]}"    # Bash
   echo "${colors[1]}"    # Zsh
   ```
   </details>

3. **Print all elements.**
   <details><summary>Solution</summary>

   ```bash
   echo "${colors[@]}"
   ```
   </details>

4. **Count the elements.**
   <details><summary>Solution</summary>

   ```bash
   echo "${#colors[@]}"
   ```
   </details>

5. **Append an element.**
   <details><summary>Solution</summary>

   ```bash
   colors+=(yellow)
   ```
   </details>

6. **Iterate, preserving spaces.**
   <details><summary>Solution</summary>

   ```bash
   for c in "${colors[@]}"; do echo "$c"; done
   ```
   </details>

7. **Change the second element.**
   <details><summary>Solution</summary>

   ```bash
   colors[1]=lime    # Bash (index 1 = 2nd)
   colors[2]=lime    # Zsh  (index 2 = 2nd)
   ```
   </details>

8. **What is the first valid index in each shell?**
   <details><summary>Solution</summary>

   ```text
   Bash: 0.  Zsh: 1.  Iterate with "${arr[@]}" to avoid depending on it.
   ```
   </details>

9. **Build an array from a file's lines.**
   <details><summary>Solution</summary>

   ```bash
   mapfile -t arr < file.txt                 # Bash
   arr=( "${(@f)$(<file.txt)}" )             # Zsh
   ```
   </details>

10. **Get a slice** of 2 elements starting at the 2nd.
    <details><summary>Solution</summary>

    ```bash
    echo "${arr[@]:1:2}"   # Bash (offset 1)
    echo "${arr[2,3]}"     # Zsh (1-based range)
    ```
    </details>
