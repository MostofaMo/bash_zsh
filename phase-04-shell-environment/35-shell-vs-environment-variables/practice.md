# Practice — Shell vs Environment Variables

1. **Create a shell (non-exported) variable** `TMPNAME=test`.
   <details><summary>Solution</summary>

   ```bash
   TMPNAME=test
   ```
   </details>

2. **Prove a child can't see it.**
   <details><summary>Solution</summary>

   ```bash
   TMPNAME=test
   bash -c 'echo "[${TMPNAME:-EMPTY}]"'   # prints [EMPTY]
   ```
   </details>

3. **Export it** and prove the child now sees it.
   <details><summary>Solution</summary>

   ```bash
   export TMPNAME
   bash -c 'echo "[$TMPNAME]"'   # prints [test]
   ```
   </details>

4. **List only exported variables.**
   <details><summary>Solution</summary>

   ```bash
   env        # or printenv
   ```
   </details>

5. **List all shell variables** (including non-exported).
   <details><summary>Solution</summary>

   ```bash
   set
   ```
   </details>

6. **One-line set + export** for `API=key`.
   <details><summary>Solution</summary>

   ```bash
   export API=key
   ```
   </details>

7. **Why doesn't a program see your unexported variable?**
   <details><summary>Solution</summary>

   ```text
   Programs are separate processes that inherit the parent's ENVIRONMENT only.
   Unexported shell variables aren't part of the environment, so they aren't
   passed to children.
   ```
   </details>

8. **Set a variable for just one program** without exporting it for the session.
   <details><summary>Solution</summary>

   ```bash
   FOO=bar myprogram     # FOO exists only for myprogram's run
   ```
   </details>

9. **Unexport a variable** (keep it as a shell var) — Bash.
   <details><summary>Solution</summary>

   ```bash
   export -n SHARED      # removes the export attribute, keeps the value
   ```
   </details>

10. **(Zsh) Export using `typeset`.**
    <details><summary>Solution</summary>

    ```bash
    typeset -x MYVAR=hello   # equivalent to: export MYVAR=hello
    ```
    </details>
