# Practice — Zsh Themes & Prompts

1. **Write a Zsh PROMPT showing `user@host` then `%`.**
   <details><summary>Solution</summary>

   ```zsh
   PROMPT='%n@%m %# '
   ```
   </details>

2. **Show the current directory (with `~`) in green.**
   <details><summary>Solution</summary>

   ```zsh
   PROMPT='%F{green}%~%f %# '
   ```
   </details>

3. **Put a clock on the right side of the prompt.**
   <details><summary>Solution</summary>

   ```zsh
   RPROMPT='%*'
   ```
   </details>

4. **Render `%~` right now without changing your prompt.**
   <details><summary>Solution</summary>

   ```zsh
   print -P '%~'
   ```
   </details>

5. **Show a green `✔` or red `✘` based on the last command's exit status.**
   <details><summary>Solution</summary>

   ```zsh
   PROMPT='%(?.%F{green}✔%f.%F{red}✘%f) %# '
   ```
   </details>

6. **Enable command substitution inside the prompt.**
   <details><summary>Solution</summary>

   ```zsh
   setopt prompt_subst
   ```
   </details>

7. **List the built-in prompt themes.**
   <details><summary>Solution</summary>

   ```zsh
   autoload -Uz promptinit; promptinit; prompt -l
   ```
   </details>

8. **Make the username bold.**
   <details><summary>Solution</summary>

   ```zsh
   PROMPT='%B%n%b %# '
   ```
   </details>

9. **What is the Bash equivalent of Zsh's `%~`?**
   <details><summary>Solution</summary>

   `\w` in `PS1`.
   </details>

10. **Show the current git branch in the prompt (requires prompt_subst).**
    <details><summary>Solution</summary>

    ```zsh
    setopt prompt_subst
    PROMPT='%~ $(git branch --show-current 2>/dev/null) %# '
    ```
    </details>
