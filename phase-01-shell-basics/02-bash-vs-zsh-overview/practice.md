# Practice — Bash vs Zsh Overview

1. **Run the same loop in both shells.** Print 1..3.
   - *Hint:* `for i in 1 2 3; do ...; done` works in both.
   <details><summary>Solution</summary>

   ```bash
   for i in 1 2 3; do echo "$i"; done   # identical in Bash and Zsh
   ```
   </details>

2. **Print which shell you are using interactively.**
   - *Hint:* `$0` often holds the shell name; `$SHELL` holds your login shell.
   <details><summary>Solution</summary>

   ```bash
   echo "$0"
   echo "$SHELL"
   ```
   </details>

3. **Make an array and print its first element.** Notice the index difference.
   - *Hint:* `arr=(a b c)` then index it.
   <details><summary>Solution</summary>

   ```bash
   # Bash (0-indexed):
   arr=(a b c); echo "${arr[0]}"   # a
   # Zsh (1-indexed):
   arr=(a b c); echo "${arr[1]}"   # a
   ```
   </details>

4. **Print the whole array** in both shells (this is the same).
   - *Hint:* `${arr[@]}`.
   <details><summary>Solution</summary>

   ```bash
   arr=(a b c); echo "${arr[@]}"   # a b c — same in both
   ```
   </details>

5. **Identify the config file for each shell.**
   - *Hint:* one ends in `bashrc`, the other `zshrc`.
   <details><summary>Solution</summary>

   ```text
   Bash → ~/.bashrc      Zsh → ~/.zshrc
   ```
   </details>

6. **Test word-splitting.** Put `a b c` in a variable, pass it unquoted to a
   function/`set --`, and count the arguments in each shell.
   - *Hint:* `set -- $var; echo $#`.
   <details><summary>Solution</summary>

   ```bash
   v="a b c"; set -- $v; echo "$#"
   # Bash → 3 (splits)   Zsh → 1 (no split)
   ```
   </details>

7. **Force the SAME behavior in both.** Always quoting prevents surprises.
   - *Hint:* quote the variable.
   <details><summary>Solution</summary>

   ```bash
   v="a b c"; set -- "$v"; echo "$#"   # 1 in both — quoting wins
   ```
   </details>

8. **Pick the right shebang.** Write the first line of a script meant for Zsh.
   - *Hint:* `#!/usr/bin/env ...`.
   <details><summary>Solution</summary>

   ```bash
   #!/usr/bin/env zsh
   ```
   </details>

9. **List two interactive features Zsh is famous for.**
   - *Hint:* think completion and prompts.
   <details><summary>Solution</summary>

   ```text
   Smarter tab-completion, themeable prompts, shared history,
   spelling correction, powerful globbing. (Any two.)
   ```
   </details>

10. **Decide:** you must write a script that runs on *any* Linux server you
    don't control. Which shell do you target and why?
    <details><summary>Solution</summary>

    ```text
    Bash — it is installed virtually everywhere; Zsh often is not.
    Use `#!/usr/bin/env bash` for maximum portability.
    ```
    </details>
