# Practice — Zsh Aliases & Functions

1. **Create an alias `ll` for `ls -lah`.**
   <details><summary>Solution</summary>

   ```zsh
   alias ll='ls -lah'
   ```
   </details>

2. **Create a global alias `G` for `| grep`.**
   <details><summary>Solution</summary>

   ```zsh
   alias -g G='| grep'
   # use: ps aux G ssh
   ```
   </details>

3. **Create a suffix alias so `.md` files open in `less`.**
   <details><summary>Solution</summary>

   ```zsh
   alias -s md=less
   ```
   </details>

4. **Write a function `mkcd` that makes a dir and enters it.**
   <details><summary>Solution</summary>

   ```zsh
   mkcd() { mkdir -p "$1" && cd "$1"; }
   ```
   </details>

5. **Remove the alias `ll`.**
   <details><summary>Solution</summary>

   ```zsh
   unalias ll
   ```
   </details>

6. **List all defined aliases.**
   <details><summary>Solution</summary>

   ```zsh
   alias
   ```
   </details>

7. **Write a function that greets `$1`, defaulting to "world".**
   <details><summary>Solution</summary>

   ```zsh
   greet() { echo "Hello, ${1:-world}!"; }
   ```
   </details>

8. **Show what the word `ls` resolves to.**
   <details><summary>Solution</summary>

   ```zsh
   whence -v ls    # or: type ls
   ```
   </details>

9. **Which alias type does Bash NOT have?**
   <details><summary>Solution</summary>

   Global (`alias -g`) and suffix (`alias -s`) aliases — both Zsh-only.
   </details>

10. **Write a function taking any number of args and printing each on its own line.**
    <details><summary>Solution</summary>

    ```zsh
    each() { for a in "$@"; do echo "$a"; done; }
    ```
    </details>
