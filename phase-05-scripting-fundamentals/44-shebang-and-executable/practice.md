# Practice — Shebang and Executable Bit

1. **Write a portable Bash shebang.**
   <details><summary>Solution</summary>

   ```bash
   #!/usr/bin/env bash
   ```
   </details>

2. **Write a Zsh shebang.**
   <details><summary>Solution</summary>

   ```bash
   #!/usr/bin/env zsh
   ```
   </details>

3. **Make a script executable.**
   <details><summary>Solution</summary>

   ```bash
   chmod +x script.sh
   ```
   </details>

4. **Why use `#!/usr/bin/env bash` instead of `#!/bin/bash`?**
   <details><summary>Solution</summary>

   ```text
   `env` looks up bash in PATH, so the script works on systems where bash lives
   somewhere other than /bin (more portable).
   ```
   </details>

5. **You get "Permission denied" running `./run.sh`. Fix it.**
   <details><summary>Solution</summary>

   ```bash
   chmod +x run.sh
   ```
   </details>

6. **Does the shebang matter when you run `bash run.sh`?**
   <details><summary>Solution</summary>

   ```text
   No — you explicitly named the interpreter. The shebang only matters when you
   execute the file directly (./run.sh).
   ```
   </details>

7. **Write a shebang for a Python 3 script.**
   <details><summary>Solution</summary>

   ```bash
   #!/usr/bin/env python3
   ```
   </details>

8. **Check whether a file has the executable bit.**
   <details><summary>Solution</summary>

   ```bash
   ls -l script.sh        # look for 'x' in the permissions
   ```
   </details>

9. **Make a script executable for the owner only.**
   <details><summary>Solution</summary>

   ```bash
   chmod u+x script.sh
   ```
   </details>

10. **Create + chmod + run** a one-line greeter in three commands.
    <details><summary>Solution</summary>

    ```bash
    printf '#!/usr/bin/env bash\necho hey\n' > g.sh
    chmod +x g.sh
    ./g.sh
    ```
    </details>
