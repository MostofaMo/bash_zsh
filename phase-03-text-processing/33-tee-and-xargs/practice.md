# Practice — tee and xargs

1. **Save a command's output to a file AND show it on screen.**
   <details><summary>Solution</summary>

   ```bash
   ls -l | tee listing.txt
   ```
   </details>

2. **Append output to a log** while still displaying it.
   <details><summary>Solution</summary>

   ```bash
   date | tee -a events.log
   ```
   </details>

3. **Write to a root-owned file** without a root shell.
   <details><summary>Solution</summary>

   ```bash
   echo "net.ipv4.ip_forward=1" | sudo tee /etc/sysctl.d/99-fwd.conf
   ```
   </details>

4. **Log a build in real time** (output + errors).
   <details><summary>Solution</summary>

   ```bash
   make 2>&1 | tee build.log
   ```
   </details>

5. **Create three directories** from a single echoed list using xargs.
   <details><summary>Solution</summary>

   ```bash
   echo "a b c" | xargs mkdir
   ```
   </details>

6. **Delete files** listed by `find` using xargs.
   <details><summary>Solution</summary>

   ```bash
   find . -name '*.tmp' -print0 | xargs -0 rm
   ```
   </details>

7. **Why use `find -print0 | xargs -0`?**
   <details><summary>Solution</summary>

   ```text
   It separates items with NUL bytes instead of whitespace, so filenames
   containing spaces or newlines are handled correctly and safely.
   ```
   </details>

8. **Copy each `.jpg` into `backup/`** with `-I{}`.
   <details><summary>Solution</summary>

   ```bash
   ls *.jpg | xargs -I{} cp {} backup/
   ```
   </details>

9. **Run one command per input item.**
   <details><summary>Solution</summary>

   ```bash
   cat urls.txt | xargs -n1 curl -sO
   ```
   </details>

10. **Process a list 4 jobs in parallel.**
    <details><summary>Solution</summary>

    ```bash
    cat tasks.txt | xargs -P4 -I{} ./process.sh {}
    ```
    </details>
