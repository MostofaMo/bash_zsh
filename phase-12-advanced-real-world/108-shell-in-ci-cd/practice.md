# Practice — Shell in CI/CD

1. **What line makes a CI script fail fast?**
   <details><summary>Solution</summary>

   ```bash
   set -euo pipefail
   ```
   </details>

2. **Why avoid `read`/prompts in CI scripts?**
   <details><summary>Solution</summary>

   CI runs non-interactively; a prompt would hang the job forever. Pass input via
   env vars or flags.
   </details>

3. **How does a CI job know a step failed?**
   <details><summary>Solution</summary>

   The script's non-zero exit code.
   </details>

4. **Read a secret token without printing it.**
   <details><summary>Solution</summary>

   ```bash
   token="$API_TOKEN"   # provided by CI secrets; never echo "$token"
   ```
   </details>

5. **Why prefer bash over zsh for pipeline scripts?**
   <details><summary>Solution</summary>

   Zsh is usually not preinstalled on CI runners; bash (and `sh`) is. Fewer
   surprises and no install step.
   </details>

6. **Run two scripts, stopping if the first fails.**
   <details><summary>Solution</summary>

   ```bash
   ./lint.sh && ./test.sh
   # or with set -e: just list them on separate lines
   ```
   </details>

7. **Make a multi-line GitHub Actions `run:` step strict.**
   <details><summary>Solution</summary>

   ```yaml
   run: |
     set -euo pipefail
     ./build.sh
   ```
   </details>

8. **Persist a variable to a later GitHub Actions step.**
   <details><summary>Solution</summary>

   ```bash
   echo "VERSION=1.2.3" >> "$GITHUB_ENV"
   ```
   </details>

9. **Explicitly exit non-zero when a check fails.**
   <details><summary>Solution</summary>

   ```bash
   if ! ./check.sh; then echo "failed" >&2; exit 1; fi
   ```
   </details>

10. **Install zsh on a GitHub Actions Ubuntu runner.**
    <details><summary>Solution</summary>

    ```yaml
    - run: sudo apt-get update && sudo apt-get install -y zsh
    ```
    </details>
