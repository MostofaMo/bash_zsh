# Practice — Deleting (always test in a sandbox: `cd $(mktemp -d)`)

1. **Delete a single file** `junk.txt`.
   <details><summary>Solution</summary>

   ```bash
   rm junk.txt
   ```
   </details>

2. **Delete with a confirmation prompt.**
   <details><summary>Solution</summary>

   ```bash
   rm -i important.txt
   ```
   </details>

3. **Remove an empty directory** safely.
   <details><summary>Solution</summary>

   ```bash
   rmdir emptydir   # fails (safely) if not empty
   ```
   </details>

4. **Remove a folder that has files in it.**
   - *Hint:* `rmdir` won't do it.
   <details><summary>Solution</summary>

   ```bash
   rm -r folder/
   ```
   </details>

5. **Preview what a pattern matches** before deleting.
   - *Hint:* run `ls` with the same pattern first.
   <details><summary>Solution</summary>

   ```bash
   ls *.tmp     # look
   rm *.tmp     # then leap
   ```
   </details>

6. **Delete a file whose name starts with a dash** (`-oops`).
   - *Hint:* `--` ends options.
   <details><summary>Solution</summary>

   ```bash
   rm -- -oops
   ```
   </details>

7. **Why is `rm -rf` dangerous?** Explain in one sentence.
   <details><summary>Solution</summary>

   ```text
   It recursively force-deletes with no prompts and no undo, so a wrong path
   (especially / or an empty variable) can wipe huge amounts of data instantly.
   ```
   </details>

8. **Make `rm` ask every time** in your shell.
   - *Hint:* an alias.
   <details><summary>Solution</summary>

   ```bash
   alias rm='rm -i'   # add to ~/.bashrc or ~/.zshrc
   ```
   </details>

9. **Make Bash abort on a non-matching glob** (like Zsh does).
   <details><summary>Solution</summary>

   ```bash
   shopt -s failglob
   rm *.doesnotexist   # now Bash aborts instead of passing the literal pattern
   ```
   </details>

10. **Safely empty a folder but keep the folder itself.**
    <details><summary>Solution</summary>

    ```bash
    rm -r folder/*        # removes contents, keeps 'folder'
    # (note: this misses hidden dotfiles; rm -rf folder/.[!.]* covers those)
    ```
    </details>
