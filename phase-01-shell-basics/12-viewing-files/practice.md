# Practice — Viewing Files

1. **Print a whole short file** to the screen.
   <details><summary>Solution</summary>

   ```bash
   cat notes.txt
   ```
   </details>

2. **Show only the first 10 lines** of a file.
   <details><summary>Solution</summary>

   ```bash
   head file.txt   # default is 10
   ```
   </details>

3. **Show the first 3 lines.**
   <details><summary>Solution</summary>

   ```bash
   head -n 3 file.txt
   ```
   </details>

4. **Show the last 20 lines** of a log.
   <details><summary>Solution</summary>

   ```bash
   tail -n 20 app.log
   ```
   </details>

5. **Live-follow a growing log file.**
   - *Hint:* `-f`. Ctrl+C to stop.
   <details><summary>Solution</summary>

   ```bash
   tail -f app.log
   ```
   </details>

6. **Open a long file in a scrollable pager** and quit it.
   <details><summary>Solution</summary>

   ```bash
   less /etc/services    # press q to quit
   ```
   </details>

7. **Search for the word "error"** inside `less`.
   <details><summary>Solution</summary>

   ```text
   Open with: less app.log    then type:  /error   Enter;  n = next match.
   ```
   </details>

8. **Display a file with line numbers.**
   <details><summary>Solution</summary>

   ```bash
   nl file.txt
   # or: cat -n file.txt
   ```
   </details>

9. **View lines 11–15** of a file.
   - *Hint:* combine `head` and `tail`.
   <details><summary>Solution</summary>

   ```bash
   head -n 15 file.txt | tail -n 5
   # or with sed: sed -n '11,15p' file.txt
   ```
   </details>

10. **Concatenate two files** and view them as one stream.
    <details><summary>Solution</summary>

    ```bash
    cat part1.txt part2.txt
    # add | less  to page through if long
    ```
    </details>
