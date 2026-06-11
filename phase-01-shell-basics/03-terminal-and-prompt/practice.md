# Practice — Terminal and Prompt

1. **Read your prompt.** Identify the user, host, and directory in your own prompt.
   - *Hint:* look left-to-right before the `$`.
   <details><summary>Solution</summary>

   ```text
   Format is usually user@host:directory$  — the part after ':' is your folder.
   ```
   </details>

2. **Show the raw prompt definition.**
   - *Hint:* it lives in `PS1` (Bash) or `PROMPT`/`PS1` (Zsh).
   <details><summary>Solution</summary>

   ```bash
   echo "$PS1"   # Bash
   echo "$PROMPT"  # Zsh (also $PS1)
   ```
   </details>

3. **Clear the screen.**
   - *Hint:* one short command, or Ctrl+L.
   <details><summary>Solution</summary>

   ```bash
   clear   # same in both (Ctrl+L also works)
   ```
   </details>

4. **Temporarily set a custom prompt** to `hi> `.
   - *Hint:* assign to `PS1`.
   <details><summary>Solution</summary>

   ```bash
   PS1='hi> '   # works in both; lasts until you close the terminal
   ```
   </details>

5. **What does a `#` at the end of a prompt mean?**
   <details><summary>Solution</summary>

   ```text
   You are root (the administrator). Be careful — root can change anything.
   ```
   </details>

6. **Write a Bash prompt** showing `user@host` then `$`.
   - *Hint:* `\u \h \$`.
   <details><summary>Solution</summary>

   ```bash
   PS1='\u@\h \$ '
   ```
   </details>

7. **Write the equivalent Zsh prompt.**
   - *Hint:* `%n %m %#`.
   <details><summary>Solution</summary>

   ```bash
   PROMPT='%n@%m %# '
   ```
   </details>

8. **Show only the current directory** in the prompt (Bash and Zsh).
   - *Hint:* `\w` vs `%~`.
   <details><summary>Solution</summary>

   ```bash
   PS1='\w \$ '       # Bash
   PROMPT='%~ %# '    # Zsh
   ```
   </details>

9. **Add a color** (green directory) to a Zsh prompt.
   - *Hint:* `%F{green}...%f`.
   <details><summary>Solution</summary>

   ```bash
   PROMPT='%F{green}%~%f %# '
   ```
   </details>

10. **Reset your prompt** back to default without restarting (open a new shell).
    <details><summary>Solution</summary>

    ```bash
    # Easiest: open a new terminal tab, or re-source your config:
    source ~/.bashrc    # Bash
    source ~/.zshrc     # Zsh
    ```
    </details>
