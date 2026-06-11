# Practice — Package Managers

1. **Detect whether `apt` is available.**
   <details><summary>Solution</summary>

   ```bash
   command -v apt >/dev/null && echo "have apt"
   ```
   </details>

2. **Write the apt command to install `tree` non-interactively.**
   <details><summary>Solution</summary>

   ```bash
   sudo apt install -y tree
   ```
   </details>

3. **Write the pacman command to sync and upgrade everything.**
   <details><summary>Solution</summary>

   ```bash
   sudo pacman -Syu
   ```
   </details>

4. **Check (Debian) whether `curl` is installed via dpkg.**
   <details><summary>Solution</summary>

   ```bash
   dpkg -s curl >/dev/null 2>&1 && echo installed || echo missing
   ```
   </details>

5. **Search for packages matching "json" on Fedora.**
   <details><summary>Solution</summary>

   ```bash
   dnf search json
   ```
   </details>

6. **List all explicitly installed packages on Arch.**
   <details><summary>Solution</summary>

   ```bash
   pacman -Qe
   ```
   </details>

7. **Write a portable snippet that installs `git` on either apt or dnf systems.**
   <details><summary>Solution</summary>

   ```bash
   if command -v apt >/dev/null; then sudo apt install -y git
   elif command -v dnf >/dev/null; then sudo dnf install -y git
   fi
   ```
   </details>

8. **Remove a package `foo` with apt (write the command).**
   <details><summary>Solution</summary>

   ```bash
   sudo apt remove -y foo
   ```
   </details>

9. **Update only the package index (not packages) on Debian.**
   <details><summary>Solution</summary>

   ```bash
   sudo apt update
   ```
   </details>

10. **Print which file a command (`ls`) belongs to, on Debian and on Arch.**
    <details><summary>Solution</summary>

    ```bash
    dpkg -S "$(command -v ls)"   # Debian
    pacman -Qo "$(command -v ls)" # Arch
    ```
    </details>
