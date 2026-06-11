# Practice — Getting Help

1. **Open the manual for `ls`.**
   - *Hint:* one word + the command. `q` quits.
   <details><summary>Solution</summary>

   ```bash
   man ls
   ```
   </details>

2. **Get a quick usage summary** for `grep` without opening the pager.
   <details><summary>Solution</summary>

   ```bash
   grep --help
   ```
   </details>

3. **Find out if `cd` is a program or a builtin.**
   <details><summary>Solution</summary>

   ```bash
   type cd   # 'cd is a shell builtin' in both
   ```
   </details>

4. **Read the help for a Bash builtin** (`echo`). Then do the Zsh equivalent.
   <details><summary>Solution</summary>

   ```bash
   help echo          # Bash
   run-help echo      # Zsh (or: man zshbuiltins)
   ```
   </details>

5. **Search man pages** for anything related to "directory".
   - *Hint:* `apropos`.
   <details><summary>Solution</summary>

   ```bash
   apropos directory
   ```
   </details>

6. **Jump to a section** inside a man page: search for the word "color" in
   `man ls`.
   - *Hint:* inside `man`, type `/` then the word.
   <details><summary>Solution</summary>

   ```text
   man ls   then type:  /color   then Enter; press n for next match.
   ```
   </details>

7. **Check where a command lives on disk.**
   - *Hint:* `which` or `type`.
   <details><summary>Solution</summary>

   ```bash
   which sort
   type -a sort
   ```
   </details>

8. **Find the man page path** without opening it.
   - *Hint:* `man -w`.
   <details><summary>Solution</summary>

   ```bash
   man -w ls
   ```
   </details>

9. **Read about `for` loops** in your shell's manual.
   <details><summary>Solution</summary>

   ```bash
   help for             # Bash
   man zshmisc          # Zsh (loops documented here)
   ```
   </details>

10. **List all manual sections** for `printf` (it exists both as a command and a
    C function).
    - *Hint:* `man -a` or specify a section number like `man 1 printf`.
    <details><summary>Solution</summary>

    ```bash
    man 1 printf    # the shell command
    man 3 printf    # the C library function
    man -aw printf  # show all available
    ```
    </details>
