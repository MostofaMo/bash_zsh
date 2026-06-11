# Practice — break and continue

1. **Skip a specific value** in a loop with `continue`.
   <details><summary>Solution</summary>

   ```bash
   for x in 1 2 3 4; do [[ $x == 3 ]] && continue; echo "$x"; done
   ```
   </details>

2. **Stop a loop** when you find `target`.
   <details><summary>Solution</summary>

   ```bash
   for x in "$@"; do [[ $x == target ]] && break; echo "$x"; done
   ```
   </details>

3. **Print only odd numbers** 1–10 using `continue`.
   <details><summary>Solution</summary>

   ```bash
   for i in {1..10}; do (( i % 2 == 0 )) && continue; echo "$i"; done
   ```
   </details>

4. **Skip non-files** when looping over a directory.
   <details><summary>Solution</summary>

   ```bash
   for f in *; do [[ -f $f ]] || continue; echo "$f"; done
   ```
   </details>

5. **Find the first `.conf` file** and stop.
   <details><summary>Solution</summary>

   ```bash
   for f in *; do [[ $f == *.conf ]] && { echo "$f"; break; }; done
   ```
   </details>

6. **Break out of two nested loops** at once.
   <details><summary>Solution</summary>

   ```bash
   for i in 1 2 3; do for j in 1 2 3; do (( i*j > 4 )) && break 2; done; done
   ```
   </details>

7. **Continue to the next outer iteration** from an inner loop.
   <details><summary>Solution</summary>

   ```bash
   for i in 1 2 3; do
     for j in a b c; do [[ $j == b ]] && continue 2; echo "$i$j"; done
   done
   ```
   </details>

8. **Stop reading a file** after the first blank line.
   <details><summary>Solution</summary>

   ```bash
   while IFS= read -r line; do [[ -z $line ]] && break; echo "$line"; done < f
   ```
   </details>

9. **Process only lines that aren't comments.**
   <details><summary>Solution</summary>

   ```bash
   while IFS= read -r l; do [[ $l == \#* ]] && continue; echo "$l"; done < f
   ```
   </details>

10. **Retry up to 3 times, breaking on success.**
    <details><summary>Solution</summary>

    ```bash
    for attempt in 1 2 3; do
      if do_thing; then echo "ok on try $attempt"; break; fi
      echo "retry $attempt failed"
    done
    ```
    </details>
