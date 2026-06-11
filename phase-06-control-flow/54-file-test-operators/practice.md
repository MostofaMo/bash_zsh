# Practice — File Test Operators

1. **Check a path exists.**
   <details><summary>Solution</summary>

   ```bash
   [ -e "$p" ] && echo exists
   ```
   </details>

2. **Check it's a regular file.**
   <details><summary>Solution</summary>

   ```bash
   [ -f "$p" ] && echo "file"
   ```
   </details>

3. **Check it's a directory.**
   <details><summary>Solution</summary>

   ```bash
   [ -d "$p" ] && echo "dir"
   ```
   </details>

4. **Check a file is executable.**
   <details><summary>Solution</summary>

   ```bash
   [ -x "$p" ] && echo "executable"
   ```
   </details>

5. **Check a file is non-empty.**
   <details><summary>Solution</summary>

   ```bash
   [ -s "$p" ] && echo "has content"
   ```
   </details>

6. **Check a file does NOT exist.**
   <details><summary>Solution</summary>

   ```bash
   [ ! -e "$p" ] && echo "missing"
   ```
   </details>

7. **Guard a read: exists AND readable.**
   <details><summary>Solution</summary>

   ```bash
   if [ -f "$p" ] && [ -r "$p" ]; then cat "$p"; fi
   ```
   </details>

8. **Create a directory only if it doesn't exist.**
   <details><summary>Solution</summary>

   ```bash
   [ -d build ] || mkdir build
   ```
   </details>

9. **Is `a.txt` newer than `b.txt`?**
   <details><summary>Solution</summary>

   ```bash
   [ a.txt -nt b.txt ] && echo "a is newer"
   ```
   </details>

10. **Check a path is a symlink** and show its target.
    <details><summary>Solution</summary>

    ```bash
    [ -L "$p" ] && echo "-> $(readlink "$p")"
    ```
    </details>
