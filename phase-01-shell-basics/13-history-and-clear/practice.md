# Practice — History and Clear

1. **List your recent command history.**
   <details><summary>Solution</summary>

   ```bash
   history
   ```
   </details>

2. **Show only the last 5 commands.**
   <details><summary>Solution</summary>

   ```bash
   history 5        # Zsh
   history | tail -n 5   # works in both
   ```
   </details>

3. **Re-run your previous command.**
   <details><summary>Solution</summary>

   ```bash
   !!
   ```
   </details>

4. **Re-run the previous command with sudo.**
   <details><summary>Solution</summary>

   ```bash
   sudo !!
   ```
   </details>

5. **Re-run the last command that started with `git`.**
   <details><summary>Solution</summary>

   ```bash
   !git
   ```
   </details>

6. **Search history interactively** for a command containing "tar".
   - *Hint:* a keyboard shortcut.
   <details><summary>Solution</summary>

   ```text
   Press Ctrl+R, then type: tar   (Ctrl+R again cycles older matches)
   ```
   </details>

7. **Clear the screen** two different ways.
   <details><summary>Solution</summary>

   ```bash
   clear
   # or press Ctrl+L
   ```
   </details>

8. **Find the history file** for your shell.
   <details><summary>Solution</summary>

   ```bash
   echo "$HISTFILE"
   # Bash → ~/.bash_history    Zsh → ~/.zsh_history
   ```
   </details>

9. **Make history ignore duplicate entries** (configure your shell).
   <details><summary>Solution</summary>

   ```bash
   # Bash (~/.bashrc):
   HISTCONTROL=ignoredups:erasedups
   # Zsh (~/.zshrc):
   setopt HIST_IGNORE_ALL_DUPS
   ```
   </details>

10. **Share history live across all open terminals** (Zsh) and add timestamps.
    <details><summary>Solution</summary>

    ```bash
    # Zsh (~/.zshrc):
    setopt SHARE_HISTORY EXTENDED_HISTORY
    # Bash equivalent for timestamps:
    HISTTIMEFORMAT='%F %T '
    ```
    </details>
