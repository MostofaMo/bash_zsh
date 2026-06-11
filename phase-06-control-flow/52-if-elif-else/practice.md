# Practice — if / elif / else

1. **Print "yes" if `$x` equals 5.**
   <details><summary>Solution</summary>

   ```bash
   if [ "$x" -eq 5 ]; then echo yes; fi
   ```
   </details>

2. **Print "adult" or "minor"** based on `$age >= 18`.
   <details><summary>Solution</summary>

   ```bash
   if [[ $age -ge 18 ]]; then echo adult; else echo minor; fi
   ```
   </details>

3. **Three-way branch** for negative / zero / positive.
   <details><summary>Solution</summary>

   ```bash
   if   (( n < 0 )); then echo neg
   elif (( n == 0 )); then echo zero
   else echo pos; fi
   ```
   </details>

4. **Check whether a file exists**, else create it.
   <details><summary>Solution</summary>

   ```bash
   if [[ -f notes.txt ]]; then echo "exists"; else touch notes.txt; fi
   ```
   </details>

5. **Use a command as the condition** (grep).
   <details><summary>Solution</summary>

   ```bash
   if grep -q root /etc/passwd; then echo "root present"; fi
   ```
   </details>

6. **Branch on a string** equal to "start" or "stop".
   <details><summary>Solution</summary>

   ```bash
   if [[ $cmd == start ]]; then echo starting
   elif [[ $cmd == stop ]]; then echo stopping
   else echo "unknown: $cmd"; fi
   ```
   </details>

7. **Negate a condition** (run if a file does NOT exist).
   <details><summary>Solution</summary>

   ```bash
   if [[ ! -e file ]]; then echo "no file"; fi
   ```
   </details>

8. **Nested if:** inside "file exists", check if it's empty.
   <details><summary>Solution</summary>

   ```bash
   if [[ -f f ]]; then
     if [[ -s f ]]; then echo "has content"; else echo "empty"; fi
   fi
   ```
   </details>

9. **Validate an argument count**, printing usage on failure.
   <details><summary>Solution</summary>

   ```bash
   if [[ $# -lt 1 ]]; then echo "usage: $0 <arg>"; exit 1; fi
   ```
   </details>

10. **Grade a score** (>=90 A, >=80 B, >=70 C, else F).
    <details><summary>Solution</summary>

    ```bash
    if   (( s >= 90 )); then echo A
    elif (( s >= 80 )); then echo B
    elif (( s >= 70 )); then echo C
    else echo F; fi
    ```
    </details>
