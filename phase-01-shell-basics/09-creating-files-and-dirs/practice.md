# Practice — Creating Files and Directories

1. **Create an empty file** named `report.txt`.
   <details><summary>Solution</summary>

   ```bash
   touch report.txt
   ```
   </details>

2. **Create a directory** named `work`.
   <details><summary>Solution</summary>

   ```bash
   mkdir work
   ```
   </details>

3. **Create a nested path** `work/2026/jan` in one command.
   - *Hint:* `-p`.
   <details><summary>Solution</summary>

   ```bash
   mkdir -p work/2026/jan
   ```
   </details>

4. **Create three files** `a.txt b.txt c.txt` at once.
   - *Hint:* list them, or use braces.
   <details><summary>Solution</summary>

   ```bash
   touch a.txt b.txt c.txt
   # or: touch {a,b,c}.txt
   ```
   </details>

5. **Create files `log1.txt`..`log5.txt`** with a numeric range.
   <details><summary>Solution</summary>

   ```bash
   touch log{1..5}.txt   # same in Bash and Zsh
   ```
   </details>

6. **Make a file containing the text** `Hello`.
   <details><summary>Solution</summary>

   ```bash
   echo "Hello" > hello.txt
   ```
   </details>

7. **Make three subfolders** `css js img` inside `assets` in one line.
   <details><summary>Solution</summary>

   ```bash
   mkdir -p assets/{css,js,img}
   ```
   </details>

8. **Empty an existing file** without deleting it.
   - *Hint:* redirect nothing into it.
   <details><summary>Solution</summary>

   ```bash
   > report.txt      # truncates to 0 bytes
   # or: : > report.txt
   ```
   </details>

9. **Create a file whose name contains a space** (`my notes.txt`).
   <details><summary>Solution</summary>

   ```bash
   touch "my notes.txt"
   ```
   </details>

10. **Build a mini project tree** in one go:
    `app/{src,tests,docs}` plus an empty `app/README.md`.
    <details><summary>Solution</summary>

    ```bash
    mkdir -p app/{src,tests,docs}
    touch app/README.md
    find app
    ```
    </details>
