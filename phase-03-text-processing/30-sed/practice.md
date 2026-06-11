# Practice — sed

1. **Replace the first** `cat` with `dog` on each line.
   <details><summary>Solution</summary>

   ```bash
   sed 's/cat/dog/' file.txt
   ```
   </details>

2. **Replace ALL** `cat` with `dog`.
   <details><summary>Solution</summary>

   ```bash
   sed 's/cat/dog/g' file.txt
   ```
   </details>

3. **Case-insensitive replace** of `error` → `ERROR`.
   <details><summary>Solution</summary>

   ```bash
   sed 's/error/ERROR/gI' file.txt
   ```
   </details>

4. **Print only lines 5–10** of a file.
   <details><summary>Solution</summary>

   ```bash
   sed -n '5,10p' file.txt
   ```
   </details>

5. **Delete all blank lines.**
   <details><summary>Solution</summary>

   ```bash
   sed '/^$/d' file.txt
   ```
   </details>

6. **Delete comment lines** (starting with `#`).
   <details><summary>Solution</summary>

   ```bash
   sed '/^#/d' config.conf
   ```
   </details>

7. **Edit a file in place**, replacing `localhost` with `127.0.0.1`.
   <details><summary>Solution</summary>

   ```bash
   sed -i 's/localhost/127.0.0.1/g' hosts.conf
   ```
   </details>

8. **Edit in place but keep a backup.**
   <details><summary>Solution</summary>

   ```bash
   sed -i.bak 's/old/new/g' file.txt   # creates file.txt.bak
   ```
   </details>

9. **Replace a path** containing slashes (use a different delimiter).
   <details><summary>Solution</summary>

   ```bash
   sed 's#/var/log#/tmp/log#' file.txt
   ```
   </details>

10. **Add a prefix** `>> ` to every line.
    <details><summary>Solution</summary>

    ```bash
    sed 's/^/>> /' file.txt
    ```
    </details>
