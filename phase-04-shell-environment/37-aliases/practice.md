# Practice — Aliases

1. **Create an alias `ll`** for `ls -lah`.
   <details><summary>Solution</summary>

   ```bash
   alias ll='ls -lah'
   ```
   </details>

2. **Create `..`** to go up a directory.
   <details><summary>Solution</summary>

   ```bash
   alias ..='cd ..'
   ```
   </details>

3. **List all your aliases.**
   <details><summary>Solution</summary>

   ```bash
   alias
   ```
   </details>

4. **Remove the `ll` alias.**
   <details><summary>Solution</summary>

   ```bash
   unalias ll
   ```
   </details>

5. **Run the real `ls`** ignoring an `ls` alias.
   <details><summary>Solution</summary>

   ```bash
   \ls
   # or: command ls
   ```
   </details>

6. **Make an alias permanent.**
   <details><summary>Solution</summary>

   ```bash
   echo "alias ll='ls -lah'" >> ~/.bashrc   # or ~/.zshrc
   source ~/.bashrc
   ```
   </details>

7. **Why won't an alias work inside a plain script?**
   <details><summary>Solution</summary>

   ```text
   Aliases are an interactive feature and are off by default in scripts. Use a
   function instead, or enable `shopt -s expand_aliases` (Bash).
   ```
   </details>

8. **Alias `grep` to always colorize.**
   <details><summary>Solution</summary>

   ```bash
   alias grep='grep --color=auto'
   ```
   </details>

9. **(Zsh) Create a global alias** so `| grep` becomes `G`.
   <details><summary>Solution</summary>

   ```bash
   alias -g G='| grep'
   ls -l G txt        # expands to: ls -l | grep txt
   ```
   </details>

10. **(Zsh) Create a suffix alias** so `.md` files open in `less`.
    <details><summary>Solution</summary>

    ```bash
    alias -s md=less
    README.md          # opens README.md in less
    ```
    </details>
