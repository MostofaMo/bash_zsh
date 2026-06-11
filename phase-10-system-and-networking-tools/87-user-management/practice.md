# Practice — User Management

1. **Print your username** without spawning `whoami`.
   <details><summary>Solution</summary>

   ```bash
   echo "$USER"   # zsh: $USERNAME also works
   ```
   </details>

2. **Print your numeric UID.**
   <details><summary>Solution</summary>

   ```bash
   id -u
   ```
   </details>

3. **List the groups you belong to.**
   <details><summary>Solution</summary>

   ```bash
   groups
   # or: id -nG
   ```
   </details>

4. **Find your login shell from `/etc/passwd`.**
   <details><summary>Solution</summary>

   ```bash
   getent passwd "$USER" | cut -d: -f7
   ```
   </details>

5. **Print the home directory of user `root`.**
   <details><summary>Solution</summary>

   ```bash
   getent passwd root | cut -d: -f6
   ```
   </details>

6. **Write the command (don't run) to create a user `bob` with a home dir.**
   <details><summary>Solution</summary>

   ```bash
   sudo useradd -m bob
   ```
   </details>

7. **Write the command to add `bob` to the `docker` group without removing other groups.**
   <details><summary>Solution</summary>

   ```bash
   sudo usermod -aG docker bob
   ```
   </details>

8. **Count all accounts with a UID below 1000 (system accounts).**
   <details><summary>Solution</summary>

   ```bash
   getent passwd | awk -F: '$3<1000{c++} END{print c}'
   ```
   </details>

9. **List the usernames of every account, one per line.**
   <details><summary>Solution</summary>

   ```bash
   getent passwd | cut -d: -f1
   ```
   </details>

10. **Write the command to delete user `bob` and his home directory.**
    <details><summary>Solution</summary>

    ```bash
    sudo userdel -r bob
    ```
    </details>
