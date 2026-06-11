# Practice — Writing and Running Scripts

1. **Create a script** that prints "Hi".
   <details><summary>Solution</summary>

   ```bash
   printf '#!/usr/bin/env bash\necho Hi\n' > hi.sh
   ```
   </details>

2. **Make it executable.**
   <details><summary>Solution</summary>

   ```bash
   chmod +x hi.sh
   ```
   </details>

3. **Run it directly.**
   <details><summary>Solution</summary>

   ```bash
   ./hi.sh
   ```
   </details>

4. **Run it via the interpreter** without chmod.
   <details><summary>Solution</summary>

   ```bash
   bash hi.sh
   ```
   </details>

5. **Why do you need `./` to run a local script?**
   <details><summary>Solution</summary>

   ```text
   The current directory (.) isn't in PATH for security reasons, so the shell
   won't find a script by bare name; ./ gives it an explicit path.
   ```
   </details>

6. **Run a Zsh script** explicitly under Zsh.
   <details><summary>Solution</summary>

   ```bash
   zsh script.zsh
   ```
   </details>

7. **Write a script that prints the date and your username.**
   <details><summary>Solution</summary>

   ```bash
   cat > info.sh <<'EOF'
   #!/usr/bin/env bash
   echo "Date: $(date +%F)"
   echo "User: $(whoami)"
   EOF
   chmod +x info.sh && ./info.sh
   ```
   </details>

8. **Add it to your PATH** so you can run it by name from anywhere.
   <details><summary>Solution</summary>

   ```bash
   mkdir -p ~/bin && mv hi.sh ~/bin/
   export PATH="$HOME/bin:$PATH"   # then just: hi.sh
   ```
   </details>

9. **What does `source script.sh` do differently from `./script.sh`?**
   <details><summary>Solution</summary>

   ```text
   source runs the script in your CURRENT shell, so variable/dir changes persist.
   ./script.sh runs it in a new child shell, so changes don't affect your session.
   ```
   </details>

10. **Make a script log its own start time** to a file each run.
    <details><summary>Solution</summary>

    ```bash
    cat > logrun.sh <<'EOF'
    #!/usr/bin/env bash
    echo "Ran at $(date)" >> ~/run.log
    EOF
    chmod +x logrun.sh
    ```
    </details>
