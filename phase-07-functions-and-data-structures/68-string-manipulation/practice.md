# Practice — String Manipulation

1. **Get the length** of `$s`.
   <details><summary>Solution</summary>

   ```bash
   echo "${#s}"
   ```
   </details>

2. **Extract a substring** (chars 0–4) of `$s`.
   <details><summary>Solution</summary>

   ```bash
   echo "${s:0:5}"
   ```
   </details>

3. **Get the filename** from `/a/b/c.txt` (basename).
   <details><summary>Solution</summary>

   ```bash
   p=/a/b/c.txt; echo "${p##*/}"   # c.txt
   ```
   </details>

4. **Get the directory** from the same path.
   <details><summary>Solution</summary>

   ```bash
   echo "${p%/*}"   # /a/b
   ```
   </details>

5. **Strip a `.txt` extension.**
   <details><summary>Solution</summary>

   ```bash
   echo "${file%.txt}"
   ```
   </details>

6. **Replace all spaces with underscores** in `$s`.
   <details><summary>Solution</summary>

   ```bash
   echo "${s// /_}"
   ```
   </details>

7. **Uppercase a string.**
   <details><summary>Solution</summary>

   ```bash
   echo "${s^^}"    # Bash
   echo "${s:u}"    # Zsh
   ```
   </details>

8. **Remove a leading `https://`** from a URL.
   <details><summary>Solution</summary>

   ```bash
   echo "${url#https://}"
   ```
   </details>

9. **Get the file extension** of `photo.jpeg`.
   <details><summary>Solution</summary>

   ```bash
   f=photo.jpeg; echo "${f##*.}"   # jpeg
   ```
   </details>

10. **Difference between `#` and `##`** (and `%` vs `%%`)?
    <details><summary>Solution</summary>

    ```text
    # / % remove the SHORTEST matching prefix / suffix; ## / %% remove the
    LONGEST. e.g. for a.b.c: ${v#*.} → b.c ; ${v##*.} → c.
    ```
    </details>
