# Practice — Config Files

1. **Which file holds your interactive Bash aliases?**
   <details><summary>Solution</summary>

   ```text
   ~/.bashrc
   ```
   </details>

2. **Which file holds your interactive Zsh aliases?**
   <details><summary>Solution</summary>

   ```text
   ~/.zshrc
   ```
   </details>

3. **Apply config changes without logging out.**
   <details><summary>Solution</summary>

   ```bash
   source ~/.bashrc      # or: source ~/.zshrc
   ```
   </details>

4. **Add an alias `ll`** to your shell's config.
   <details><summary>Solution</summary>

   ```bash
   echo 'alias ll="ls -lah"' >> ~/.bashrc   # or ~/.zshrc
   source ~/.bashrc
   ```
   </details>

5. **Which Zsh file runs for EVERY shell** (good for env vars)?
   <details><summary>Solution</summary>

   ```text
   ~/.zshenv
   ```
   </details>

6. **Difference between a login and a non-login shell?**
   <details><summary>Solution</summary>

   ```text
   A login shell starts at sign-in (or `ssh`/`bash -l`) and reads profile files;
   a non-login interactive shell (e.g. a new terminal tab) reads ~/.bashrc /
   ~/.zshrc instead.
   ```
   </details>

7. **Make `~/.bash_profile` also load `~/.bashrc`.**
   <details><summary>Solution</summary>

   ```bash
   # in ~/.bash_profile:
   [ -f ~/.bashrc ] && source ~/.bashrc
   ```
   </details>

8. **Where should `export PATH=...` go in Zsh** so it's set everywhere?
   <details><summary>Solution</summary>

   ```text
   ~/.zshenv (runs for all shells). Aliases/prompt belong in ~/.zshrc.
   ```
   </details>

9. **Check whether you're in a login shell** (Bash).
   <details><summary>Solution</summary>

   ```bash
   shopt -q login_shell && echo "login" || echo "non-login"
   ```
   </details>

10. **Safely test a config change** without risking your real rc file.
    <details><summary>Solution</summary>

    ```bash
    # Write a temp rc and launch a shell with it:
    tmp=$(mktemp); echo 'alias hi="echo hello"' > "$tmp"
    bash --rcfile "$tmp" -i      # Zsh: ZDOTDIR=$(dirname "$tmp") zsh
    ```
    </details>
