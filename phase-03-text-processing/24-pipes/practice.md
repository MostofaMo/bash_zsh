# Practice — Pipes

1. **Count the files** in the current directory using a pipe.
   <details><summary>Solution</summary>

   ```bash
   ls | wc -l
   ```
   </details>

2. **Show only lines containing `error`** from a log.
   <details><summary>Solution</summary>

   ```bash
   cat app.log | grep error
   # better: grep error app.log  (no useless cat)
   ```
   </details>

3. **Sort and remove duplicates** from a list.
   <details><summary>Solution</summary>

   ```bash
   sort list.txt | uniq
   ```
   </details>

4. **Count how many times each word appears.**
   <details><summary>Solution</summary>

   ```bash
   sort words.txt | uniq -c | sort -rn
   ```
   </details>

5. **Find a running process** by name.
   <details><summary>Solution</summary>

   ```bash
   ps aux | grep firefox
   ```
   </details>

6. **Show the 5 most recent `git` commands** from history.
   <details><summary>Solution</summary>

   ```bash
   history | grep git | tail -n 5
   ```
   </details>

7. **Build a 4-stage pipeline:** lines with `a`, unique, uppercase, numbered.
   <details><summary>Solution</summary>

   ```bash
   grep a file.txt | sort -u | tr '[:lower:]' '[:upper:]' | nl
   ```
   </details>

8. **Include errors in a pipe.**
   <details><summary>Solution</summary>

   ```bash
   make |& tee build.log      # |& pipes stdout AND stderr (Bash 4+, Zsh)
   ```
   </details>

9. **Explain the Bash vs Zsh pipe-scope difference** in one sentence.
   <details><summary>Solution</summary>

   ```text
   Bash runs every pipe stage in a subshell (last-stage variables are lost),
   while Zsh runs the final stage in the current shell so its variables persist.
   ```
   </details>

10. **Find the 3 biggest items** in the current directory.
    <details><summary>Solution</summary>

    ```bash
    du -sh ./* | sort -h | tail -n 3
    ```
    </details>
