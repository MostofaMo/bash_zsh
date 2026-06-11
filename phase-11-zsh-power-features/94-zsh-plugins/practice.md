# Practice — Zsh Plugins

1. **Which plugin gives fish-style history suggestions?**
   <details><summary>Solution</summary>

   zsh-autosuggestions.
   </details>

2. **Which plugin must be sourced *last*?**
   <details><summary>Solution</summary>

   zsh-syntax-highlighting.
   </details>

3. **Write the `.zshrc` line to source autosuggestions from `~/.zsh/...`.**
   <details><summary>Solution</summary>

   ```zsh
   source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
   ```
   </details>

4. **Enable the `git` and `z` plugins via Oh My Zsh.**
   <details><summary>Solution</summary>

   ```zsh
   plugins=(git z)
   ```
   </details>

5. **Clone zsh-syntax-highlighting into `~/.zsh/`.**
   <details><summary>Solution</summary>

   ```zsh
   git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting
   ```
   </details>

6. **Name a "jump to directory" plugin.**
   <details><summary>Solution</summary>

   z, zoxide, or autojump.
   </details>

7. **How do you accept an autosuggestion?**
   <details><summary>Solution</summary>

   Press the Right arrow (`→`) or End.
   </details>

8. **Safely source a plugin only if the file exists.**
   <details><summary>Solution</summary>

   ```zsh
   [[ -r "$f" ]] && source "$f"
   ```
   </details>

9. **What's Bash's nearest equivalent to syntax highlighting?**
   <details><summary>Solution</summary>

   ble.sh.
   </details>

10. **After adding a plugin to `.zshrc`, how do you activate it now?**
    <details><summary>Solution</summary>

    ```zsh
    source ~/.zshrc   # or open a new terminal
    ```
    </details>
