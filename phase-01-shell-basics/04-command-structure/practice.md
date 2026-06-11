# Practice — Command Structure

1. **Identify the parts** of `ls -l /tmp`.
   - *Hint:* command / option / argument.
   <details><summary>Solution</summary>

   ```text
   command = ls   option = -l   argument = /tmp
   ```
   </details>

2. **Run a command with no options or arguments.**
   <details><summary>Solution</summary>

   ```bash
   ls   # same in both
   ```
   </details>

3. **Add the long-listing option** to `ls`.
   <details><summary>Solution</summary>

   ```bash
   ls -l
   ```
   </details>

4. **Bundle two short options** to show all files in long format.
   - *Hint:* `-a` (all) and `-l` (long).
   <details><summary>Solution</summary>

   ```bash
   ls -la   # same as ls -a -l
   ```
   </details>

5. **Use a long option.** Sort a file in reverse using the word form.
   <details><summary>Solution</summary>

   ```bash
   sort --reverse file.txt
   ```
   </details>

6. **Pass an option with a value.** Tell `ls` to colorize always.
   - *Hint:* `--color=always`.
   <details><summary>Solution</summary>

   ```bash
   ls --color=always
   ```
   </details>

7. **Quote an argument with a space.** List a folder named `My Files`.
   <details><summary>Solution</summary>

   ```bash
   ls "My Files"   # quotes keep it one argument
   ```
   </details>

8. **Handle a filename starting with a dash.** Remove a file literally named
   `-weird`.
   - *Hint:* `--` ends option parsing.
   <details><summary>Solution</summary>

   ```bash
   rm -- -weird
   ```
   </details>

9. **Count arguments.** How many arguments are in `cp a b c dest/`?
   <details><summary>Solution</summary>

   ```text
   Four arguments: a, b, c, dest/  (command = cp, no options)
   ```
   </details>

10. **Compose it all.** Long-list, all files, human-readable sizes, of `/etc`.
    - *Hint:* `-l -a -h` bundles to `-lah`.
    <details><summary>Solution</summary>

    ```bash
    ls -lah /etc   # same in Bash and Zsh
    ```
    </details>
