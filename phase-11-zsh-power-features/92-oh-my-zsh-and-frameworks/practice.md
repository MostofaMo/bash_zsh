# Practice — Oh My Zsh & Frameworks

1. **Write the line in `~/.zshrc` that sets the theme to `agnoster`.**
   <details><summary>Solution</summary>

   ```zsh
   ZSH_THEME="agnoster"
   ```
   </details>

2. **Enable the `git`, `docker`, and `z` plugins in Oh My Zsh.**
   <details><summary>Solution</summary>

   ```zsh
   plugins=(git docker z)
   ```
   </details>

3. **Check from the shell whether Oh My Zsh is installed.**
   <details><summary>Solution</summary>

   ```bash
   [[ -d ~/.oh-my-zsh ]] && echo yes || echo no
   ```
   </details>

4. **Name the Bash equivalent of Oh My Zsh.**
   <details><summary>Solution</summary>

   bash-it.
   </details>

5. **Which prompt tool works in both Bash and Zsh?**
   <details><summary>Solution</summary>

   Starship.
   </details>

6. **After editing `~/.zshrc`, reload it without opening a new terminal.**
   <details><summary>Solution</summary>

   ```zsh
   source ~/.zshrc
   ```
   </details>

7. **Write the command to update Oh My Zsh.**
   <details><summary>Solution</summary>

   ```zsh
   omz update     # older: upgrade_oh_my_zsh
   ```
   </details>

8. **Where does Oh My Zsh install by default?**
   <details><summary>Solution</summary>

   `~/.oh-my-zsh` (the `$ZSH` variable).
   </details>

9. **Name two Zsh plugin managers other than Oh My Zsh.**
   <details><summary>Solution</summary>

   zinit, antidote, zplug, zgenom (any two).
   </details>

10. **Write the line that sources Oh My Zsh in `.zshrc`.**
    <details><summary>Solution</summary>

    ```zsh
    source "$ZSH/oh-my-zsh.sh"
    ```
    </details>
