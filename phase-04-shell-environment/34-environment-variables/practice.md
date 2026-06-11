# Practice — Environment Variables

1. **Print your home directory** via a variable.
   <details><summary>Solution</summary>

   ```bash
   echo "$HOME"
   ```
   </details>

2. **List all environment variables.**
   <details><summary>Solution</summary>

   ```bash
   printenv      # or: env
   ```
   </details>

3. **Show your `PATH`.**
   <details><summary>Solution</summary>

   ```bash
   echo "$PATH"
   ```
   </details>

4. **Set and export** a variable `PROJECT=demo`, visible to child programs.
   <details><summary>Solution</summary>

   ```bash
   export PROJECT=demo
   ```
   </details>

5. **Set a variable for a single command** only.
   <details><summary>Solution</summary>

   ```bash
   DEBUG=1 ./myscript.sh
   ```
   </details>

6. **Add `~/bin` to the front of PATH.**
   <details><summary>Solution</summary>

   ```bash
   export PATH="$HOME/bin:$PATH"
   # Zsh array style: path=("$HOME/bin" $path)
   ```
   </details>

7. **Why export?** What's the difference between `X=1` and `export X=1`?
   <details><summary>Solution</summary>

   ```text
   X=1 sets a shell variable visible only in the current shell. export X=1 marks
   it for export, so child processes (programs you launch) also see it.
   ```
   </details>

8. **Change your default editor** to nano.
   <details><summary>Solution</summary>

   ```bash
   export EDITOR=nano
   ```
   </details>

9. **Make a PATH change permanent.**
   <details><summary>Solution</summary>

   ```bash
   # Add to ~/.bashrc or ~/.zshrc:
   export PATH="$HOME/bin:$PATH"
   ```
   </details>

10. **Remove a variable** from the environment.
    <details><summary>Solution</summary>

    ```bash
    unset PROJECT
    ```
    </details>
