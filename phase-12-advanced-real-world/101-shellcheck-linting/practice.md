# Practice — ShellCheck & Linting

1. **Lint a script named `deploy.sh`.**
   <details><summary>Solution</summary>

   ```bash
   shellcheck deploy.sh
   ```
   </details>

2. **What does SC2086 warn about?**
   <details><summary>Solution</summary>

   An unquoted variable expansion — risk of word-splitting and globbing. Fix by
   quoting: `"$var"`.
   </details>

3. **Disable one check for a single line, with a reason.**
   <details><summary>Solution</summary>

   ```bash
   # shellcheck disable=SC2086  # word-splitting is intended here
   cmd $args
   ```
   </details>

4. **Tell ShellCheck the script is bash.**
   <details><summary>Solution</summary>

   ```bash
   # shellcheck shell=bash
   ```
   </details>

5. **Show only warnings and errors (skip info/style).**
   <details><summary>Solution</summary>

   ```bash
   shellcheck -S warning script.sh
   ```
   </details>

6. **Format a script in place with 2-space indents.**
   <details><summary>Solution</summary>

   ```bash
   shfmt -w -i 2 script.sh
   ```
   </details>

7. **Lint a snippet piped from stdin.**
   <details><summary>Solution</summary>

   ```bash
   echo 'rm $x' | shellcheck -
   ```
   </details>

8. **How do you syntax-check a Zsh script (since ShellCheck can't)?**
   <details><summary>Solution</summary>

   ```bash
   zsh -n script.zsh
   ```
   </details>

9. **Fix this line:** `if [ $n == 5 ]; then`
   <details><summary>Solution</summary>

   ```bash
   if [ "$n" -eq 5 ]; then    # quote, and use -eq for numbers
   ```
   </details>

10. **Lint every `.sh` file in a project recursively.**
    <details><summary>Solution</summary>

    ```bash
    find . -name '*.sh' -exec shellcheck {} +
    ```
    </details>
