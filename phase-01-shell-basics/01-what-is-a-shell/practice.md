# Practice — What Is a Shell?

1. **Print a greeting.** Make the shell print `Hello from my shell`.
   - *Hint:* the command that prints text is `echo`.
   <details><summary>Solution</summary>

   ```bash
   echo "Hello from my shell"   # same in Bash and Zsh
   ```
   </details>

2. **Find your username.** Print who you are logged in as.
   - *Hint:* one word, asks "who am I".
   <details><summary>Solution</summary>

   ```bash
   whoami   # same in Bash and Zsh
   ```
   </details>

3. **Show the date.** Print the current date and time.
   - *Hint:* the command is named after what it shows.
   <details><summary>Solution</summary>

   ```bash
   date   # same in Bash and Zsh
   ```
   </details>

4. **Where am I?** Print the directory you are currently in.
   - *Hint:* Print Working Directory.
   <details><summary>Solution</summary>

   ```bash
   pwd   # same in Bash and Zsh
   ```
   </details>

5. **Combine text and a command.** Print `I am: <yourname>` on one line.
   - *Hint:* use `$(...)` to drop a command's output inside a string.
   <details><summary>Solution</summary>

   ```bash
   echo "I am: $(whoami)"   # same in Bash and Zsh
   ```
   </details>

6. **Which shell am I in right now?** Print the name of your current shell.
   - *Hint:* there is an environment variable called `SHELL`.
   <details><summary>Solution</summary>

   ```bash
   echo "$SHELL"   # same in Bash and Zsh
   ```
   </details>

7. **Run two commands on one line.** Show the date *and* your username.
   - *Hint:* separate commands with a semicolon `;`.
   <details><summary>Solution</summary>

   ```bash
   date ; whoami   # same in Bash and Zsh
   ```
   </details>

8. **Find your shell's version.** Print the Bash version, then (if installed) Zsh.
   - *Hint:* most programs accept `--version`.
   <details><summary>Solution</summary>

   ```bash
   bash --version
   zsh --version
   ```
   </details>

9. **Make the shell calculate.** Print the result of `2 + 2`.
   - *Hint:* arithmetic goes inside `$(( ... ))`.
   <details><summary>Solution</summary>

   ```bash
   echo $(( 2 + 2 ))   # same in Bash and Zsh
   ```
   </details>

10. **Discover what a command is.** Find out where the `echo`/`ls` program lives.
    - *Hint:* `type` (and `which`) reveal what a name refers to.
    <details><summary>Solution</summary>

    ```bash
    type echo
    type ls
    # In Zsh, `type` works the same; `which` also works in both.
    ```
    </details>
