# 09 — Creating Files and Directories

## What it is
How to make new, empty files and new folders from the command line, using
`touch`, `mkdir`, and quick redirection tricks.

## Why it matters
Before you can edit or fill a file, it has to exist. Scripts constantly create
working directories and placeholder files.

## Key concepts (in plain language)
- **`touch file`** — create an empty file (or update its timestamp if it exists).
- **`mkdir folder`** — make a directory.
- **`mkdir -p a/b/c`** — make a whole nested path at once (no error if it exists).
- **`> file`** — redirect "nothing" into a file to create/empty it.
- **`echo text > file`** — create a file containing `text`.

## Examples
```bash
touch notes.txt                 # empty file
mkdir project                   # one folder
mkdir -p project/src/utils      # nested folders in one go
echo "first line" > hello.txt   # file with content
> empty.log                     # create/truncate to empty
```

## Bash vs Zsh Differences
- **`touch`, `mkdir`, `mkdir -p`, `> file`** — same in both.
- **Brace expansion** (a handy way to create many at once) works in both:
  ```bash
  mkdir -p site/{css,js,img}        # makes three folders
  touch file{1..3}.txt              # file1.txt file2.txt file3.txt
  ```
  One subtlety: if a brace pattern matches nothing as a glob, **Bash leaves it
  literal** while **Zsh errors** ("no matches found") for *globs* — but plain
  brace *expansion* like `{1..3}` behaves the same in both.

