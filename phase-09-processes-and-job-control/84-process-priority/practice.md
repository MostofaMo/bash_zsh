# Practice — Process Priority

1. **Run a backup script at the lowest priority.**
   <details><summary>Solution</summary>

   ```bash
   nice -n 19 ./backup.sh
   ```
   </details>

2. **What niceness value is the highest priority?**
   <details><summary>Solution</summary>

   ```text
   -20 (lowest number = highest priority). +19 is the lowest priority.
   ```
   </details>

3. **Check a process's current niceness.**
   <details><summary>Solution</summary>

   ```bash
   ps -o pid,ni,comm -p 12345
   ```
   </details>

4. **Lower a running process's priority** to niceness 10.
   <details><summary>Solution</summary>

   ```bash
   renice -n 10 -p 12345
   ```
   </details>

5. **Raise a process's priority** (note the requirement).
   <details><summary>Solution</summary>

   ```bash
   sudo renice -n -5 -p 12345   # negative niceness needs root
   ```
   </details>

6. **Why can't a normal user set negative niceness?**
   <details><summary>Solution</summary>

   ```text
   Giving a process MORE CPU than default could starve others, so only root may
   set priorities higher than the default (negative niceness).
   ```
   </details>

7. **Run a CPU-heavy command without disturbing interactive use.**
   <details><summary>Solution</summary>

   ```bash
   nice -n 15 ffmpeg -i in.mov out.mp4
   ```
   </details>

8. **Which `top`/`ps` column shows niceness?**
   <details><summary>Solution</summary>

   ```text
   The NI column.
   ```
   </details>

9. **Give a process the lowest disk I/O priority.**
   <details><summary>Solution</summary>

   ```bash
   ionice -c3 ./io_heavy.sh    # class 3 = idle
   ```
   </details>

10. **Start a job at low CPU AND low I/O priority** together.
    <details><summary>Solution</summary>

    ```bash
    nice -n 19 ionice -c3 ./big_backup.sh
    ```
    </details>
