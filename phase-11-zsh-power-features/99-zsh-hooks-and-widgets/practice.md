# Practice — Zsh Hooks & Widgets

1. **Autoload the hook helper.**
   <details><summary>Solution</summary>

   ```zsh
   autoload -Uz add-zsh-hook
   ```
   </details>

2. **Run a function before every prompt.**
   <details><summary>Solution</summary>

   ```zsh
   add-zsh-hook precmd myfunc
   ```
   </details>

3. **Run a function every time you `cd`.**
   <details><summary>Solution</summary>

   ```zsh
   add-zsh-hook chpwd myfunc
   ```
   </details>

4. **Run a function just before each command executes.**
   <details><summary>Solution</summary>

   ```zsh
   add-zsh-hook preexec myfunc
   ```
   </details>

5. **Define a widget and register it with ZLE.**
   <details><summary>Solution</summary>

   ```zsh
   my-widget() { LBUFFER+="hi"; }
   zle -N my-widget
   ```
   </details>

6. **Bind Ctrl-G to that widget.**
   <details><summary>Solution</summary>

   ```zsh
   bindkey '^G' my-widget
   ```
   </details>

7. **What is the Bash analogue of `precmd`?**
   <details><summary>Solution</summary>

   `PROMPT_COMMAND`.
   </details>

8. **What is the Bash analogue of `preexec`?**
   <details><summary>Solution</summary>

   A `trap '...' DEBUG`.
   </details>

9. **Handle SIGINT (Ctrl-C) the Zsh way with a trap function.**
   <details><summary>Solution</summary>

   ```zsh
   TRAPINT() { echo "caught Ctrl-C"; return 130; }
   ```
   </details>

10. **Which two hooks have no Bash equivalent?**
    <details><summary>Solution</summary>

    `chpwd` and `periodic`.
    </details>
