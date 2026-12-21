#!/usr/bin/env bash
# Install dotfiles (bash, vim, emacs) into $HOME.
# Existing files are backed up to ~/.dotfiles-backup/<timestamp>/ before being replaced.
#
# Usage: ./setup.sh            # install
#        ./setup.sh --dry-run  # show what would happen
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/dotfiles"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=1

# source (relative to dotfiles/)  ->  destination (relative to $HOME)
FILES=(
    "bashrc:.bashrc"
    "bash_profile:.bash_profile"
    "vimrc:.vimrc"
    "vim/colors/hercules.vim:.vim/colors/hercules.vim"
    "emacs.d/init.el:.emacs.d/init.el"
    "emacs.d/themes/hercules-theme.el:.emacs.d/themes/hercules-theme.el"
)

run() { if (( DRY_RUN )); then echo "  [dry-run] $*"; else "$@"; fi; }

for entry in "${FILES[@]}"; do
    src="$SRC/${entry%%:*}"
    dest="$HOME/${entry#*:}"

    if [[ -e "$dest" ]] && cmp -s "$src" "$dest"; then
        echo "unchanged  ~/${entry#*:}"
        continue
    fi

    if [[ -e "$dest" || -L "$dest" ]]; then
        run mkdir -p "$BACKUP/$(dirname "${entry#*:}")"
        run mv "$dest" "$BACKUP/${entry#*:}"
        echo "backed up  ~/${entry#*:}"
    fi

    run mkdir -p "$(dirname "$dest")"
    run cp "$src" "$dest"
    echo "installed  ~/${entry#*:}"
done

[[ -d "$BACKUP" ]] && echo "Backups saved in $BACKUP"
echo "Done. Run 'source ~/.bashrc' or open a new shell."
