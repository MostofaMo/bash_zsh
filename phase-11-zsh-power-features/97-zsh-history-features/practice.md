# Practice — Zsh History Features

1. **Set the history file and sizes in `.zshrc`.**
   <details><summary>Solution</summary>

   ```zsh
   HISTFILE=~/.zsh_history
   HISTSIZE=50000
   SAVEHIST=50000
   ```
   </details>

2. **Share history live across all open terminals.**
   <details><summary>Solution</summary>

   ```zsh
   setopt share_history
   ```
   </details>

3. **Stop duplicate commands from being saved.**
   <details><summary>Solution</summary>

   ```zsh
   setopt hist_ignore_all_dups
   ```
   </details>

4. **Hide a command from history by typing a leading space.**
   <details><summary>Solution</summary>

   ```zsh
   setopt hist_ignore_space
   ```
   </details>

5. **Search history incrementally.**
   <details><summary>Solution</summary>

   Press `Ctrl-R`, then type.
   </details>

6. **Re-run the previous command.**
   <details><summary>Solution</summary>

   ```zsh
   !!
   ```
   </details>

7. **Insert the last argument of the previous command.**
   <details><summary>Solution</summary>

   ```zsh
   !$        # e.g. mkdir foo; cd !$
   ```
   </details>

8. **List the entire history (not just recent) in Zsh.**
   <details><summary>Solution</summary>

   ```zsh
   history 1
   ```
   </details>

9. **Store timestamps with each history entry.**
   <details><summary>Solution</summary>

   ```zsh
   setopt extended_history
   ```
   </details>

10. **What is the Bash equivalent of `setopt share_history`?**
    <details><summary>Solution</summary>

    Roughly: `shopt -s histappend` plus `PROMPT_COMMAND='history -a; history -n'`.
    </details>
