# Practice — select Menus

1. **Build a menu** of `yes no` and print the choice.
   <details><summary>Solution</summary>

   ```bash
   select c in yes no; do echo "you chose $c"; break; done
   ```
   </details>

2. **Set a custom prompt** with `PS3`.
   <details><summary>Solution</summary>

   ```bash
   PS3="Your selection: "
   ```
   </details>

3. **Use `case` inside select** to handle each option.
   <details><summary>Solution</summary>

   ```bash
   select c in a b quit; do
     case "$c" in a) echo A ;; b) echo B ;; quit) break ;; esac
   done
   ```
   </details>

4. **Why does select loop forever** without `break`?
   <details><summary>Solution</summary>

   ```text
   select re-displays the menu after each choice; only `break` (or EOF/Ctrl+D)
   exits the loop.
   ```
   </details>

5. **Handle an invalid number.**
   <details><summary>Solution</summary>

   ```bash
   select c in a b; do
     [[ -z $c ]] && { echo "invalid: $REPLY"; continue; }
     echo "$c"; break
   done
   ```
   </details>

6. **What is `$REPLY`** in a select loop?
   <details><summary>Solution</summary>

   ```text
   The raw text/number the user typed, before mapping to the chosen item.
   ```
   </details>

7. **Add a "quit" option** that exits.
   <details><summary>Solution</summary>

   ```bash
   select c in start stop quit; do [[ $c == quit ]] && break; echo "$c"; done
   ```
   </details>

8. **Build a menu from a file's lines** (sketch).
   <details><summary>Solution</summary>

   ```bash
   mapfile -t opts < menu.txt          # Bash; Zsh: opts=("${(@f)$(<menu.txt)}")
   select c in "${opts[@]}"; do echo "$c"; break; done
   ```
   </details>

9. **Menu of files** in the current directory.
   <details><summary>Solution</summary>

   ```bash
   select f in *; do [[ -n $f ]] && { echo "picked $f"; break; }; done
   ```
   </details>

10. **Re-prompt on invalid input until a valid choice** is made.
    <details><summary>Solution</summary>

    ```bash
    PS3="Choose: "
    select c in red green blue; do
      if [[ -n $c ]]; then echo "color: $c"; break
      else echo "invalid ($REPLY), try again"; fi
    done
    ```
    </details>
