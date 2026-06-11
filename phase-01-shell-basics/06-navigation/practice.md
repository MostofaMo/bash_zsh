# Practice — Navigation

1. **Print where you currently are.**
   <details><summary>Solution</summary>

   ```bash
   pwd
   ```
   </details>

2. **Go to your home directory** two different ways.
   <details><summary>Solution</summary>

   ```bash
   cd ~
   cd            # with no argument, also goes home
   ```
   </details>

3. **Go up one level** from wherever you are.
   <details><summary>Solution</summary>

   ```bash
   cd ..
   ```
   </details>

4. **Go up two levels in one command.**
   - *Hint:* chain `..`.
   <details><summary>Solution</summary>

   ```bash
   cd ../..
   ```
   </details>

5. **List hidden files** in the current directory.
   - *Hint:* hidden names start with a dot.
   <details><summary>Solution</summary>

   ```bash
   ls -a
   ```
   </details>

6. **Jump to `/tmp`, then back to where you were** with a single toggle.
   <details><summary>Solution</summary>

   ```bash
   cd /tmp
   cd -        # returns to the previous directory
   ```
   </details>

7. **Use the directory stack:** push `/etc`, do something, then pop back.
   <details><summary>Solution</summary>

   ```bash
   pushd /etc
   popd
   ```
   </details>

8. **Enable AUTO_CD in Zsh** and use it to enter `/tmp` by name.
   <details><summary>Solution</summary>

   ```bash
   # Zsh only:
   setopt auto_cd
   /tmp          # changes into /tmp, no `cd` needed
   # Bash has no built-in equivalent.
   ```
   </details>

9. **List a directory without going into it.**
   - *Hint:* give `ls` an argument.
   <details><summary>Solution</summary>

   ```bash
   ls /etc
   ```
   </details>

10. **Combine:** from home, enter `projects/web` in one command, confirm with `pwd`.
    <details><summary>Solution</summary>

    ```bash
    cd ~/projects/web && pwd
    ```
    </details>
