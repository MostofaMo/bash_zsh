# Practice — Git Hooks with Shell

1. **Where do a repo's hooks live?**
   <details><summary>Solution</summary>

   `.git/hooks/`
   </details>

2. **What makes a hook active (besides the right name)?**
   <details><summary>Solution</summary>

   It must be executable (`chmod +x`).
   </details>

3. **Which hook runs before a commit is created?**
   <details><summary>Solution</summary>

   `pre-commit`.
   </details>

4. **How does a hook abort the operation?**
   <details><summary>Solution</summary>

   By exiting with a non-zero status.
   </details>

5. **List the staged files in a pre-commit hook.**
   <details><summary>Solution</summary>

   ```bash
   git diff --cached --name-only --diff-filter=ACM
   ```
   </details>

6. **Write a hook that blocks committing files containing "PRIVATE_KEY".**
   <details><summary>Solution</summary>

   ```bash
   git diff --cached -U0 | grep -q 'PRIVATE_KEY' && { echo blocked >&2; exit 1; } || exit 0
   ```
   </details>

7. **Which hook validates the commit message?**
   <details><summary>Solution</summary>

   `commit-msg` (it receives the message file path as `$1`).
   </details>

8. **Run the test suite before pushing.**
   <details><summary>Solution</summary>

   ```bash
   # .git/hooks/pre-push
   make test || exit 1
   ```
   </details>

9. **Share hooks across a team via a tracked directory.**
   <details><summary>Solution</summary>

   ```bash
   git config core.hooksPath .githooks
   ```
   </details>

10. **Bypass hooks for one commit (and why it's discouraged).**
    <details><summary>Solution</summary>

    ```bash
    git commit --no-verify
    ```
    It skips the safety checks — use sparingly.
    </details>
