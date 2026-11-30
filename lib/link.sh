#!/bin/sh
#
# link SRC DEST
#
# Symlink SRC to DEST. If DEST already exists and is not already a link to
# SRC, it is moved to ~/.dotfiles-backup/<timestamp>/ first, so nothing is
# ever silently overwritten.
#

DOTFILES_BACKUP_DIR="${DOTFILES_BACKUP_DIR:-$HOME/.dotfiles-backup/$(date +%Y%m%d%H%M%S)}"

link() {
    src="$1"
    dest="$2"

    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
        echo "  ok      $dest"
        return 0
    fi

    if [ -e "$dest" ] || [ -L "$dest" ]; then
        mkdir -p "$DOTFILES_BACKUP_DIR"
        mv "$dest" "$DOTFILES_BACKUP_DIR/"
        echo "  backup  $dest -> $DOTFILES_BACKUP_DIR/"
    fi

    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    echo "  link    $dest -> $src"
}
