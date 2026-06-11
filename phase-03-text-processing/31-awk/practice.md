# Practice — awk

1. **Print the first column** of a whitespace-separated file.
   <details><summary>Solution</summary>

   ```bash
   awk '{ print $1 }' file.txt
   ```
   </details>

2. **Print columns 1 and 3** of a CSV.
   <details><summary>Solution</summary>

   ```bash
   awk -F',' '{ print $1, $3 }' data.csv
   ```
   </details>

3. **Print usernames** from `/etc/passwd`.
   <details><summary>Solution</summary>

   ```bash
   awk -F: '{ print $1 }' /etc/passwd
   ```
   </details>

4. **Print only lines where column 3 > 100.**
   <details><summary>Solution</summary>

   ```bash
   awk -F',' '$3 > 100' data.csv
   ```
   </details>

5. **Sum the values** in column 2.
   <details><summary>Solution</summary>

   ```bash
   awk '{ s += $2 } END { print s }' file.txt
   ```
   </details>

6. **Compute the average** of column 2.
   <details><summary>Solution</summary>

   ```bash
   awk '{ s += $2; n++ } END { print s/n }' file.txt
   ```
   </details>

7. **Print line numbers** alongside each line.
   <details><summary>Solution</summary>

   ```bash
   awk '{ print NR, $0 }' file.txt
   ```
   </details>

8. **Print only the last field** of each line.
   <details><summary>Solution</summary>

   ```bash
   awk '{ print $NF }' file.txt
   ```
   </details>

9. **Count lines matching** `error` (awk version of grep -c).
   <details><summary>Solution</summary>

   ```bash
   awk '/error/ { c++ } END { print c }' app.log
   ```
   </details>

10. **Group and sum** column 3 by category in column 1.
    <details><summary>Solution</summary>

    ```bash
    awk -F',' '{ t[$1] += $3 } END { for (k in t) print k, t[k] }' data.csv
    ```
    </details>
