# Practice — nohup and disown

1. **Run a script that survives logout.**
   <details><summary>Solution</summary>

   ```bash
   nohup ./task.sh &
   ```
   </details>

2. **Capture a nohup job's output** to a specific file.
   <details><summary>Solution</summary>

   ```bash
   nohup ./task.sh > task.log 2>&1 &
   ```
   </details>

3. **Where does nohup output go by default?**
   <details><summary>Solution</summary>

   ```text
   To a file named nohup.out in the current directory (if you don't redirect).
   ```
   </details>

4. **Detach a job you already started** with `&`.
   <details><summary>Solution</summary>

   ```bash
   ./task.sh &
   disown
   ```
   </details>

5. **Protect job 1 from HUP** but keep it in the job table.
   <details><summary>Solution</summary>

   ```bash
   disown -h %1
   ```
   </details>

6. **(Zsh) Start and detach in one step.**
   <details><summary>Solution</summary>

   ```bash
   ./task.sh &!     # Zsh-only shorthand for: ./task.sh & disown
   ```
   </details>

7. **Why does closing a terminal kill background jobs?**
   <details><summary>Solution</summary>

   ```text
   The terminal sends SIGHUP to its jobs on close. nohup/disown make jobs ignore
   or detach from that HUP so they keep running.
   ```
   </details>

8. **Start a reattachable session** for a long interactive task.
   <details><summary>Solution</summary>

   ```bash
   tmux new -s build      # detach with Ctrl+b d; reattach: tmux attach -t build
   ```
   </details>

9. **Run a command over SSH that keeps running after disconnect.**
   <details><summary>Solution</summary>

   ```bash
   ssh host 'nohup ./job.sh >job.log 2>&1 &'
   ```
   </details>

10. **Combine nohup with a log and check on it later.**
    <details><summary>Solution</summary>

    ```bash
    nohup ./long.sh > run.log 2>&1 &
    tail -f run.log        # watch progress; Ctrl+C to stop watching (job keeps running)
    ```
    </details>
