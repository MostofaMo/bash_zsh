# Bash + Zsh: A Complete, Hands-On Learning Path

A self-paced course that takes you from "I've never opened a terminal" to "I can write
robust, production-grade shell tools" — covering **both Bash and Zsh** side by side, so
you always know what's universal and what's shell-specific.

- **12 phases**, **110 topics**, **440 files**.
- Every topic folder contains the same four files:
  1. **`README.md`** — plain-English explanation + a clearly-marked **Bash vs Zsh Differences** section.
  2. **`examples.sh`** — runnable, heavily-commented **Bash** script.
  3. **`examples.zsh`** — the **Zsh** equivalent, highlighting Zsh-specific syntax.
  4. **`practice.md`** — 8–10 exercises (easy → hard) with hints and collapsible solutions for **both shells**.

---

## How to use this repo

Work through it **in order** — each phase builds on the last. For every topic, run the
same simple loop:

1. **Read** `README.md` — understand *what* the topic is and *why* it matters.
2. **Run the examples** — see it actually work, and read the comments:
   ```bash
   cd phase-01-shell-basics/01-what-is-a-shell
   bash examples.sh        # run the Bash version
   zsh  examples.zsh       # run the Zsh version (install zsh first — see below)
   ```
   The `examples.sh` scripts are **self-contained and safe**: they sandbox their work in
   temporary directories, clean up after themselves, and never touch your real config,
   crontab, or system files.
3. **Practice** — open `practice.md`, try each exercise *before* expanding the
   `<details>` solution. This is where the learning sticks.
4. **Tick the box** in the checklist below as you finish each topic.

> **Tip:** Read the Bash version first (it's the most common shell), then the Zsh
> version to spot the differences. The "Bash vs Zsh Differences" section in each
> `README.md` calls out exactly what changes — and says *"same in both"* when nothing does.

---

## Bash vs Zsh: Quick Overview

Both are **POSIX-family shells**: most everyday commands, pipes, redirection, and basic
scripting are **identical**. They differ in interactive comfort and a handful of
scripting details.

| Aspect | Bash | Zsh |
| --- | --- | --- |
| **Philosophy** | The ubiquitous default; maximum portability; the assumed shell for scripts. | Interactive power-user shell; richer completion, globbing, and customization. |
| **Default on** | Most Linux distros, Git Bash, older macOS. | macOS (since Catalina), many power users' setups. |
| **Config files** | `~/.bashrc` (interactive), `~/.bash_profile` (login). | `~/.zshrc` (interactive), `~/.zshenv`, `~/.zprofile`. |
| **Array indexing** | **0-based** (`${a[0]}` is first). | **1-based** (`${a[1]}` is first). |
| **Unquoted `$var`** | Word-splits and globs (a common bug source). | Does **not** word-split by default (safer). |
| **`echo` escapes** | Literal by default; needs `echo -e`. | Interprets escapes by default. |
| **Globbing** | `shopt -s globstar extglob nullglob` to opt in. | `**` built in; **glob qualifiers** like `*(.om[1,5])`. |
| **Case conversion** | `${v^^}` / `${v,,}`. | `${v:u}` / `${v:l}`. |
| **Frameworks** | bash-it, Starship. | Oh My Zsh, Prezto, zinit; Starship. |
| **Extras** | — | Global & suffix aliases, `zmv`, `zparseopts`, hooks, ZLE widgets. |

**Bottom line:** learn Bash for scripts and portability; enjoy Zsh for a nicer
interactive experience. Everything you learn transfers — this course makes the gaps
explicit so neither shell surprises you.

---

## Installing & switching to Zsh

**Install Zsh:**

```bash
# Debian / Ubuntu
sudo apt update && sudo apt install -y zsh

# Fedora
sudo dnf install -y zsh

# Arch
sudo pacman -S zsh

# macOS (already included; to get the newest via Homebrew)
brew install zsh
```

**Check the version and try it out (without committing):**

```bash
zsh --version
zsh            # start an interactive zsh session; type 'exit' to return
```

**Make Zsh your default login shell (optional):**

```bash
which zsh                 # e.g. /usr/bin/zsh — must be listed in /etc/shells
chsh -s "$(which zsh)"    # change your login shell; log out and back in
```

> Prefer to keep Bash as default while learning Zsh? Just run `zsh` when you want it —
> you don't have to switch your login shell to use this course. To go back to Bash as
> default: `chsh -s "$(which bash)"`.

**First-time Zsh setup:** the very first interactive launch offers a config wizard
(`zsh-newuser-install`). You can pick the defaults, or skip it and explore
**Phase 11** to build your own `~/.zshrc`.

---

## The Roadmap

### Phase 1 — Shell Basics
- [ ] [01 — What is a Shell](phase-01-shell-basics/01-what-is-a-shell/)
- [ ] [02 — Bash vs Zsh Overview](phase-01-shell-basics/02-bash-vs-zsh-overview/)
- [ ] [03 — Terminal and Prompt](phase-01-shell-basics/03-terminal-and-prompt/)
- [ ] [04 — Command Structure](phase-01-shell-basics/04-command-structure/)
- [ ] [05 — Getting Help](phase-01-shell-basics/05-getting-help/)
- [ ] [06 — Navigation](phase-01-shell-basics/06-navigation/)
- [ ] [07 — Filesystem Hierarchy](phase-01-shell-basics/07-filesystem-hierarchy/)
- [ ] [08 — Absolute vs Relative Paths](phase-01-shell-basics/08-absolute-vs-relative-paths/)
- [ ] [09 — Creating Files and Dirs](phase-01-shell-basics/09-creating-files-and-dirs/)
- [ ] [10 — Copy, Move, Rename](phase-01-shell-basics/10-copy-move-rename/)
- [ ] [11 — Deleting](phase-01-shell-basics/11-deleting/)
- [ ] [12 — Viewing Files](phase-01-shell-basics/12-viewing-files/)
- [ ] [13 — History and Clear](phase-01-shell-basics/13-history-and-clear/)

### Phase 2 — Files, Permissions & Links
- [ ] [14 — Wildcards and Globbing](phase-02-files-permissions-links/14-wildcards-and-globbing/)
- [ ] [15 — File Permissions](phase-02-files-permissions-links/15-file-permissions/)
- [ ] [16 — Ownership](phase-02-files-permissions-links/16-ownership/)
- [ ] [17 — Special Permissions](phase-02-files-permissions-links/17-special-permissions/)
- [ ] [18 — umask](phase-02-files-permissions-links/18-umask/)
- [ ] [19 — Hard and Symbolic Links](phase-02-files-permissions-links/19-hard-and-symbolic-links/)
- [ ] [20 — Finding Files](phase-02-files-permissions-links/20-finding-files/)
- [ ] [21 — Compression and Archives](phase-02-files-permissions-links/21-compression-and-archives/)

### Phase 3 — Text Processing
- [ ] [22 — echo and printf](phase-03-text-processing/22-echo-and-printf/)
- [ ] [23 — Redirection](phase-03-text-processing/23-redirection/)
- [ ] [24 — Pipes](phase-03-text-processing/24-pipes/)
- [ ] [25 — Standard Streams](phase-03-text-processing/25-standard-streams/)
- [ ] [26 — grep](phase-03-text-processing/26-grep/)
- [ ] [27 — cut, sort, uniq](phase-03-text-processing/27-cut-sort-uniq/)
- [ ] [28 — wc](phase-03-text-processing/28-wc/)
- [ ] [29 — tr](phase-03-text-processing/29-tr/)
- [ ] [30 — sed](phase-03-text-processing/30-sed/)
- [ ] [31 — awk](phase-03-text-processing/31-awk/)
- [ ] [32 — Regular Expressions](phase-03-text-processing/32-regular-expressions/)
- [ ] [33 — tee and xargs](phase-03-text-processing/33-tee-and-xargs/)

### Phase 4 — Shell Environment
- [ ] [34 — Environment Variables](phase-04-shell-environment/34-environment-variables/)
- [ ] [35 — Shell vs Environment Variables](phase-04-shell-environment/35-shell-vs-environment-variables/)
- [ ] [36 — Config Files: bashrc vs zshrc](phase-04-shell-environment/36-config-files-bashrc-vs-zshrc/)
- [ ] [37 — Aliases](phase-04-shell-environment/37-aliases/)
- [ ] [38 — Command Substitution](phase-04-shell-environment/38-command-substitution/)
- [ ] [39 — Quoting](phase-04-shell-environment/39-quoting/)
- [ ] [40 — Tilde and Brace Expansion](phase-04-shell-environment/40-tilde-and-brace-expansion/)
- [ ] [41 — Command Chaining](phase-04-shell-environment/41-command-chaining/)
- [ ] [42 — Extended Globbing (Zsh)](phase-04-shell-environment/42-globbing-extended-zsh/)

### Phase 5 — Scripting Fundamentals
- [ ] [43 — Writing and Running Scripts](phase-05-scripting-fundamentals/43-writing-and-running-scripts/)
- [ ] [44 — Shebang and Executable](phase-05-scripting-fundamentals/44-shebang-and-executable/)
- [ ] [45 — Variables](phase-05-scripting-fundamentals/45-variables/)
- [ ] [46 — Reading User Input](phase-05-scripting-fundamentals/46-reading-user-input/)
- [ ] [47 — Positional Parameters](phase-05-scripting-fundamentals/47-positional-parameters/)
- [ ] [48 — Arithmetic](phase-05-scripting-fundamentals/48-arithmetic/)
- [ ] [49 — Comments](phase-05-scripting-fundamentals/49-comments/)
- [ ] [50 — Exit Status and Codes](phase-05-scripting-fundamentals/50-exit-status-and-codes/)

### Phase 6 — Control Flow
- [ ] [51 — Conditional Tests](phase-06-control-flow/51-conditional-tests/)
- [ ] [52 — if / elif / else](phase-06-control-flow/52-if-elif-else/)
- [ ] [53 — String and Numeric Comparisons](phase-06-control-flow/53-string-and-numeric-comparisons/)
- [ ] [54 — File Test Operators](phase-06-control-flow/54-file-test-operators/)
- [ ] [55 — case Statements](phase-06-control-flow/55-case-statements/)
- [ ] [56 — for Loops](phase-06-control-flow/56-for-loops/)
- [ ] [57 — while Loops](phase-06-control-flow/57-while-loops/)
- [ ] [58 — until Loops](phase-06-control-flow/58-until-loops/)
- [ ] [59 — break and continue](phase-06-control-flow/59-break-and-continue/)
- [ ] [60 — select Menus](phase-06-control-flow/60-select-menus/)

### Phase 7 — Functions & Data Structures
- [ ] [61 — Functions](phase-07-functions-and-data-structures/61-functions/)
- [ ] [62 — Function Arguments and Returns](phase-07-functions-and-data-structures/62-function-arguments-and-returns/)
- [ ] [63 — Local vs Global Variables](phase-07-functions-and-data-structures/63-local-vs-global-variables/)
- [ ] [64 — Indexed Arrays](phase-07-functions-and-data-structures/64-indexed-arrays/)
- [ ] [65 — Associative Arrays](phase-07-functions-and-data-structures/65-associative-arrays/)
- [ ] [66 — Array Operations](phase-07-functions-and-data-structures/66-array-operations/)
- [ ] [67 — Array Indexing: Bash vs Zsh](phase-07-functions-and-data-structures/67-array-indexing-bash-vs-zsh/)
- [ ] [68 — String Manipulation](phase-07-functions-and-data-structures/68-string-manipulation/)
- [ ] [69 — Parameter Expansion](phase-07-functions-and-data-structures/69-parameter-expansion/)

### Phase 8 — Advanced Scripting
- [ ] [70 — Heredocs and Herestrings](phase-08-advanced-scripting/70-heredocs-and-herestrings/)
- [ ] [71 — Traps and Signal Handling](phase-08-advanced-scripting/71-traps-and-signal-handling/)
- [ ] [72 — Process Substitution](phase-08-advanced-scripting/72-process-substitution/)
- [ ] [73 — getopts](phase-08-advanced-scripting/73-getopts/)
- [ ] [74 — Debugging Scripts](phase-08-advanced-scripting/74-debugging-scripts/)
- [ ] [75 — Error Handling](phase-08-advanced-scripting/75-error-handling/)
- [ ] [76 — Logging](phase-08-advanced-scripting/76-logging/)
- [ ] [77 — Subshells](phase-08-advanced-scripting/77-subshells/)
- [ ] [78 — source vs execute](phase-08-advanced-scripting/78-source-vs-execute/)

### Phase 9 — Processes & Job Control
- [ ] [79 — Viewing Processes](phase-09-processes-and-job-control/79-viewing-processes/)
- [ ] [80 — Background and Foreground Jobs](phase-09-processes-and-job-control/80-background-and-foreground-jobs/)
- [ ] [81 — Killing Processes](phase-09-processes-and-job-control/81-killing-processes/)
- [ ] [82 — Signals](phase-09-processes-and-job-control/82-signals/)
- [ ] [83 — nohup and disown](phase-09-processes-and-job-control/83-nohup-and-disown/)
- [ ] [84 — Process Priority](phase-09-processes-and-job-control/84-process-priority/)
- [ ] [85 — Scheduling: cron and at](phase-09-processes-and-job-control/85-scheduling-cron-and-at/)

### Phase 10 — System & Networking Tools
- [ ] [86 — System Info](phase-10-system-and-networking-tools/86-system-info/)
- [ ] [87 — User Management](phase-10-system-and-networking-tools/87-user-management/)
- [ ] [88 — Networking Tools](phase-10-system-and-networking-tools/88-networking-tools/)
- [ ] [89 — Package Managers](phase-10-system-and-networking-tools/89-package-managers/)
- [ ] [90 — Monitoring and Logs](phase-10-system-and-networking-tools/90-monitoring-logs/)
- [ ] [91 — Disk and Mount](phase-10-system-and-networking-tools/91-disk-and-mount/)

### Phase 11 — Zsh Power Features
- [ ] [92 — Oh My Zsh and Frameworks](phase-11-zsh-power-features/92-oh-my-zsh-and-frameworks/)
- [ ] [93 — Zsh Themes and Prompts](phase-11-zsh-power-features/93-zsh-themes-and-prompts/)
- [ ] [94 — Zsh Plugins](phase-11-zsh-power-features/94-zsh-plugins/)
- [ ] [95 — Zsh Autocompletion](phase-11-zsh-power-features/95-zsh-autocompletion/)
- [ ] [96 — Zsh Globbing Qualifiers](phase-11-zsh-power-features/96-zsh-globbing-qualifiers/)
- [ ] [97 — Zsh History Features](phase-11-zsh-power-features/97-zsh-history-features/)
- [ ] [98 — Zsh Aliases and Functions](phase-11-zsh-power-features/98-zsh-aliases-and-functions/)
- [ ] [99 — Zsh Hooks and Widgets](phase-11-zsh-power-features/99-zsh-hooks-and-widgets/)

### Phase 12 — Advanced & Real-World
- [ ] [100 — Robust, Reusable Scripts](phase-12-advanced-real-world/100-robust-reusable-scripts/)
- [ ] [101 — ShellCheck and Linting](phase-12-advanced-real-world/101-shellcheck-linting/)
- [ ] [102 — Working with JSON (jq)](phase-12-advanced-real-world/102-working-with-json-jq/)
- [ ] [103 — Text Reports and Pipelines](phase-12-advanced-real-world/103-text-reports-pipelines/)
- [ ] [104 — Automation Scripts](phase-12-advanced-real-world/104-automation-scripts/)
- [ ] [105 — Combining sed, awk and grep](phase-12-advanced-real-world/105-combining-sed-awk-grep/)
- [ ] [106 — Cron Automation Projects](phase-12-advanced-real-world/106-cron-automation-projects/)
- [ ] [107 — Git Hooks with Shell](phase-12-advanced-real-world/107-git-hooks-with-shell/)
- [ ] [108 — Shell in CI/CD](phase-12-advanced-real-world/108-shell-in-ci-cd/)
- [ ] [109 — Security Best Practices](phase-12-advanced-real-world/109-security-best-practices/)
- [ ] [110 — Building a CLI Tool](phase-12-advanced-real-world/110-building-a-cli-tool/)

---

## A note on safety

Every `examples.sh` / `examples.zsh` is written to be **safe to run as-is**. Scripts
that demonstrate destructive or system-changing operations (deleting files, editing
your crontab, managing users, killing processes) do so inside **temporary sandboxes**,
operate only on **files they created**, or simply **print the command they *would*
run** instead of running it. Your real configuration, data, and system are never
touched.

Happy hacking — start with **[Phase 1, Topic 01](phase-01-shell-basics/01-what-is-a-shell/)**.
