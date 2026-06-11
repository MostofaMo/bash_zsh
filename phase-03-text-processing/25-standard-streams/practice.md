# Practice — Standard Streams

1. **Name the three streams and their numbers.**
   <details><summary>Solution</summary>

   ```text
   0 = stdin, 1 = stdout, 2 = stderr.
   ```
   </details>

2. **Capture only stdout** of a command to `out.txt`.
   <details><summary>Solution</summary>

   ```bash
   cmd > out.txt        # same as 1> out.txt
   ```
   </details>

3. **Capture only stderr** to `err.txt`.
   <details><summary>Solution</summary>

   ```bash
   cmd 2> err.txt
   ```
   </details>

4. **Split** a command's normal output and its errors into two files.
   <details><summary>Solution</summary>

   ```bash
   cmd 1> out.txt 2> err.txt
   ```
   </details>

5. **Combine** both streams into one file.
   <details><summary>Solution</summary>

   ```bash
   cmd > all.txt 2>&1
   ```
   </details>

6. **Print an error message to stderr** from inside a script.
   <details><summary>Solution</summary>

   ```bash
   echo "Something failed" >&2
   ```
   </details>

7. **Why does `cmd > out.txt` still show errors on screen?**
   <details><summary>Solution</summary>

   ```text
   `>` only redirects stdout (stream 1). Errors go on stderr (stream 2), which
   is still attached to the terminal.
   ```
   </details>

8. **Discard stdout but keep errors visible.**
   <details><summary>Solution</summary>

   ```bash
   cmd > /dev/null
   ```
   </details>

9. **Pipe only stdout** to `grep` while letting errors print normally.
   <details><summary>Solution</summary>

   ```bash
   cmd | grep something      # pipes carry stdout; stderr still hits the screen
   ```
   </details>

10. **Send a function's results to stdout and its progress to stderr** so the
    results can be piped cleanly. Sketch it.
    <details><summary>Solution</summary>

    ```bash
    process() {
      echo "starting..." >&2     # progress on stderr
      echo "the-actual-result"   # result on stdout
    }
    process | tr a-z A-Z         # only the result flows through the pipe
    ```
    </details>
