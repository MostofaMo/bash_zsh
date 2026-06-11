# Practice — Array Indexing: Bash vs Zsh

1. **Given `arr=(x y z)`, get the first element** in each shell.
   <details><summary>Solution</summary>

   ```bash
   echo "${arr[0]}"   # Bash → x
   echo "${arr[1]}"   # Zsh  → x
   ```
   </details>

2. **Get the last element** (works in both).
   <details><summary>Solution</summary>

   ```bash
   echo "${arr[-1]}"   # z in both
   ```
   </details>

3. **What does `${arr[0]}` give in Zsh?**
   <details><summary>Solution</summary>

   ```text
   An empty string — Zsh indexing starts at 1, so index 0 is unused.
   ```
   </details>

4. **What does bare `$arr` give in each shell?**
   <details><summary>Solution</summary>

   ```text
   Bash: only the first element. Zsh: all elements joined by spaces. Use
   "${arr[@]}" to mean "all" in both.
   ```
   </details>

5. **Print all elements** portably.
   <details><summary>Solution</summary>

   ```bash
   echo "${arr[@]}"
   ```
   </details>

6. **Iterate without assuming the base index.**
   <details><summary>Solution</summary>

   ```bash
   for e in "${arr[@]}"; do echo "$e"; done
   ```
   </details>

7. **Get the count** (same in both).
   <details><summary>Solution</summary>

   ```bash
   echo "${#arr[@]}"
   ```
   </details>

8. **Access the second element** in a way that works in BOTH shells.
   <details><summary>Solution</summary>

   ```bash
   # No single subscript works for both; instead grab via slice from the start:
   # Bash: ${arr[@]:1:1}   Zsh: ${arr[2]}
   # Portable trick: set -- "${arr[@]}"; echo "$2"   (positional params are 1-based in both)
   set -- "${arr[@]}"; echo "$2"
   ```
   </details>

9. **List the index numbers** of the array.
   <details><summary>Solution</summary>

   ```bash
   echo "${!arr[@]}"   # Bash (0..)
   echo "${(k)arr}"    # Zsh  (1..)
   ```
   </details>

10. **Write an index-agnostic "first element" helper.**
    <details><summary>Solution</summary>

    ```bash
    first() { set -- "$@"; echo "$1"; }     # positional params are 1-based everywhere
    first "${arr[@]}"
    ```
    </details>
