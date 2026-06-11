Here's a Bash learning roadmap, basics to advanced, serial-wise:

## PHASE 1: Bash Basics
1. What is Bash & the shell (terminal, prompt)
2. Opening terminal & running first command
3. Command structure (command, options, arguments)
4. Getting help (man, help, --help, info, tldr)
5. Navigation (pwd, cd, ls)
6. File system hierarchy (/, /home, /etc, /var, etc.)
7. Absolute vs relative paths
8. Creating files & dirs (touch, mkdir)
9. Copying, moving, renaming (cp, mv)
10. Deleting (rm, rmdir)
11. Viewing files (cat, less, more, head, tail)
12. Clearing & history (clear, history)

## PHASE 2: Files, Permissions & Links
13. File types & wildcards/globbing (*, ?, [])
14. File permissions (rwx, chmod)
15. Ownership (chown, chgrp)
16. Special permissions (setuid, setgid, sticky bit)
17. umask
18. Hard links & symbolic links (ln)
19. Finding files (find, locate, which, whereis)
20. File compression & archives (tar, gzip, zip, unzip)

## PHASE 3: Text Processing
21. echo & printf
22. Redirection (>, >>, <)
23. Pipes (|)
24. Standard streams (stdin, stdout, stderr)
25. grep & pattern searching
26. cut, sort, uniq
27. wc (word/line/char count)
28. tr (translate/delete characters)
29. sed (stream editor basics)
30. awk (field processing basics)
31. Regular expressions in bash
32. tee, xargs

## PHASE 4: Shell Environment
33. Environment variables (env, export, PATH)
34. Shell variables vs environment variables
35. .bashrc, .bash_profile, .profile
36. Aliases
37. Command substitution ($(...), backticks)
38. Quoting (single, double, escaping)
39. Tilde & brace expansion
40. Command chaining (;, &&, ||)

## PHASE 5: Bash Scripting Fundamentals
41. Writing & running a script (shebang #!/bin/bash)
42. Making scripts executable (chmod +x)
43. Variables in scripts
44. Reading user input (read)
45. Positional parameters ($1, $2, $@, $#)
46. Arithmetic operations (expr, $((...)), let)
47. Comments
48. Exit status & exit codes ($?)

## PHASE 6: Control Flow
49. Conditional tests ([ ], [[ ]], test)
50. if / elif / else
51. String & numeric comparisons
52. File test operators
53. case statements
54. for loops
55. while loops
56. until loops
57. break & continue
58. select loops (menus)

## PHASE 7: Functions & Data Structures
59. Functions (defining, calling)
60. Function arguments & return values
61. Local vs global variables
62. Indexed arrays
63. Associative arrays
64. Array operations (loop, slice, length)
65. String manipulation (substring, replace, length)
66. Parameter expansion (default values, etc.)

## PHASE 8: Advanced Scripting
67. Heredocs & herestrings (<<, <<<)
68. Exit traps & signal handling (trap)
69. Process substitution (<(...), >(...))
70. getopts (parsing flags/options)
71. Debugging scripts (set -x, set -e, set -u, bash -x)
72. Error handling best practices
73. Logging in scripts
74. Subshells vs current shell
75. Source vs execute (. / source)

## PHASE 9: Processes & Job Control
76. Viewing processes (ps, top, htop)
77. Background & foreground jobs (&, fg, bg, jobs)
78. Killing processes (kill, killall, pkill)
79. Signals (SIGTERM, SIGKILL, etc.)
80. nohup & disown
81. Process priority (nice, renice)
82. Scheduling (cron, crontab, at)

## PHASE 10: System & Networking Tools
83. System info (uname, df, du, free, uptime)
84. User management (whoami, who, id, sudo)
85. Networking (ping, curl, wget, ssh, scp)
86. Package managers (apt, yum, dnf, brew)
87. Monitoring logs (tail -f, journalctl)
88. Disk & mount (mount, lsblk, fdisk)

## PHASE 11: Advanced / Real-World
89. Writing robust reusable scripts
90. ShellCheck (linting scripts)
91. Working with JSON (jq)
92. Working with CSV/text reports
93. Automation scripts (backups, cleanup)
94. Combining sed + awk + grep pipelines
95. Cron-based automation projects
96. Git hooks with bash
97. Bash in CI/CD pipelines
98. Security best practices in scripts
99. Performance & optimization tips
100. Building a complete CLI tool project

Want me to give you a Claude Code prompt (like the Python one) that auto-generates all 100 folders with READMEs, runnable `.sh` files, and practice sheets?
