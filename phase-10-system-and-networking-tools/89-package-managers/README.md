# 89 — Package Managers

## What it is
Tools that **install, update, and remove software** from curated repositories. Which
one you use depends on the distro: **`apt`** (Debian/Ubuntu), **`dnf`** (Fedora),
**`pacman`** (Arch), plus universal ones like **`flatpak`** and **`snap`**.

## Why it matters
Almost every setup or provisioning script installs packages. Knowing the right tool
and its query commands lets you check what's installed and automate installs safely.

## Key concepts (in plain language)
- **apt**: `sudo apt update`, `sudo apt install pkg`, `apt search x`, `apt list --installed`.
- **dnf**: `sudo dnf install pkg`, `dnf search x`, `dnf list installed`.
- **pacman**: `sudo pacman -Syu`, `sudo pacman -S pkg`, `pacman -Ss x`, `pacman -Q`.
- Install commands need **root**; *query* commands usually don't.
- **Detecting the manager**: check which command exists, then branch.

## Examples
```bash
# Debian/Ubuntu
sudo apt update && sudo apt install -y git
# Fedora
sudo dnf install -y git
# Arch
sudo pacman -S --noconfirm git
```

## Bash vs Zsh Differences
**Same in both** — package managers are external programs. Detecting them is just
`command -v`, which works identically in both shells.

