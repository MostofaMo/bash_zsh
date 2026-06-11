# Practice — Subshells

1. **Run commands in a subshell.**
   <details><summary>Solution</summary>

   ```bash
   ( echo "in subshell" )
   ```
   </details>

2. **Show that a `cd` in a subshell doesn't leak.**
   <details><summary>Solution</summary>

   ```bash
   pwd; ( cd /tmp; pwd ); pwd    # last pwd unchanged
   ```
   </details>

3. **Show that a variable change in `( )` is lost.**
   <details><summary>Solution</summary>

   ```bash
   x=1; ( x=2 ); echo "$x"   # 1
   ```
   </details>

4. **Make the change persist** with `{ }`.
   <details><summary>Solution</summary>

   ```bash
   x=1; { x=2; }; echo "$x"  # 2
   ```
   </details>

5. **Name three things that create a subshell.**
   <details><summary>Solution</summary>

   ```text
   ( ) grouping, command substitution $(...), backgrounding with &, and (in Bash)
   each stage of a pipeline.
   ```
   </details>

6. **Build a project without changing your current directory.**
   <details><summary>Solution</summary>

   ```bash
   ( cd build && make )
   ```
   </details>

7. **Why is `cmd | read v` then `echo $v` empty in Bash?**
   <details><summary>Solution</summary>

   ```text
   The read runs in a subshell (pipe stage), so v is set there and lost when the
   subshell ends. Zsh keeps it (last stage in current shell).
   ```
   </details>

8. **Fix that in Bash** so `v` survives.
   <details><summary>Solution</summary>

   ```bash
   read -r v < <(cmd)        # process substitution, no subshell for read
   # or: shopt -s lastpipe (in a non-interactive shell)
   ```
   </details>

9. **Run a block with a different umask** without affecting the rest.
   <details><summary>Solution</summary>

   ```bash
   ( umask 077; touch secret )   # umask change confined to the subshell
   ```
   </details>

10. **Compare `$$` and `$BASHPID`** inside a subshell.
    <details><summary>Solution</summary>

    ```bash
    echo "$$ $BASHPID"; ( echo "$$ $BASHPID" )
    # $$ stays the parent PID; $BASHPID differs in the subshell.
    ```
    </details>
