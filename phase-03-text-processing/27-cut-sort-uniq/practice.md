# Practice — cut, sort, uniq

1. **Extract the first comma-separated field** of `data.csv`.
   <details><summary>Solution</summary>

   ```bash
   cut -d',' -f1 data.csv
   ```
   </details>

2. **Get all usernames** from `/etc/passwd` (colon-separated, field 1).
   <details><summary>Solution</summary>

   ```bash
   cut -d':' -f1 /etc/passwd
   ```
   </details>

3. **Keep fields 1 and 3** of a CSV.
   <details><summary>Solution</summary>

   ```bash
   cut -d',' -f1,3 data.csv
   ```
   </details>

4. **Sort a list alphabetically.**
   <details><summary>Solution</summary>

   ```bash
   sort names.txt
   ```
   </details>

5. **Sort numbers** correctly (10 after 9).
   <details><summary>Solution</summary>

   ```bash
   sort -n nums.txt
   ```
   </details>

6. **Sort a CSV by the 2nd column numerically.**
   <details><summary>Solution</summary>

   ```bash
   sort -t',' -k2 -n data.csv
   ```
   </details>

7. **Remove duplicate lines** (input may be unsorted).
   <details><summary>Solution</summary>

   ```bash
   sort file.txt | uniq      # or: sort -u file.txt
   ```
   </details>

8. **Count occurrences** of each line, most frequent first.
   <details><summary>Solution</summary>

   ```bash
   sort file.txt | uniq -c | sort -rn
   ```
   </details>

9. **Show only lines that are duplicated.**
   <details><summary>Solution</summary>

   ```bash
   sort file.txt | uniq -d
   ```
   </details>

10. **Build a frequency table of words** in a text file.
    <details><summary>Solution</summary>

    ```bash
    tr -s ' ' '\n' < text.txt | sort | uniq -c | sort -rn
    ```
    </details>
