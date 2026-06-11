# Practice — Quoting

1. **Print `$HOME` literally** (the text, not its value).
   <details><summary>Solution</summary>

   ```bash
   echo '$HOME'
   ```
   </details>

2. **Print the value of `$HOME`** safely.
   <details><summary>Solution</summary>

   ```bash
   echo "$HOME"
   ```
   </details>

3. **Make a file named `my notes.txt`** (with the space).
   <details><summary>Solution</summary>

   ```bash
   touch "my notes.txt"
   ```
   </details>

4. **Print** `Price: $10` literally.
   <details><summary>Solution</summary>

   ```bash
   echo 'Price: $10'
   # or: echo "Price: \$10"
   ```
   </details>

5. **Mix literal and expanded:** print `User $USER is ` then your username.
   <details><summary>Solution</summary>

   ```bash
   echo "User \$USER is $USER"
   ```
   </details>

6. **Why does `rm $file` break if `file="a b"`?** (Bash)
   <details><summary>Solution</summary>

   ```text
   Unquoted, Bash splits "a b" into two words, so rm tries to delete 'a' and 'b'
   separately. Quote it: rm "$file".
   ```
   </details>

7. **Loop over filenames safely**, even with spaces.
   <details><summary>Solution</summary>

   ```bash
   for f in *.txt; do echo "[$f]"; mv "$f" "/tmp/$f"; done   # quote every use
   ```
   </details>

8. **Embed a command's output** inside a quoted string.
   <details><summary>Solution</summary>

   ```bash
   echo "Today: $(date +%F)"
   ```
   </details>

9. **Put a double quote inside a double-quoted string.**
   <details><summary>Solution</summary>

   ```bash
   echo "She said \"hi\""
   ```
   </details>

10. **Explain why a bare `$var` is risky in Bash but tolerated in Zsh.**
    <details><summary>Solution</summary>

    ```text
    Bash word-splits and globs unquoted expansions, breaking values with spaces
    or glob chars. Zsh doesn't word-split bare scalars, so it often "just works"
    — but quoting ("$var") is the correct, portable habit for both.
    ```
    </details>
