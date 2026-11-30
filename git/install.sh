#!/bin/sh

DIR="$(cd "$(dirname "$0")" && pwd)"
. "$DIR/../lib/link.sh"

echo "Linking git config"
link "$DIR/gitconfig" "$HOME/.gitconfig"
link "$DIR/gitignore_global" "$HOME/.gitignore_global"

# Identity lives in ~/.gitconfig.local so it never gets committed here
LOCAL="$HOME/.gitconfig.local"
touch "$LOCAL"

if [ -z "$(git config --file "$LOCAL" user.name)" ] && [ -t 0 ]; then
    printf "git user.name: "
    read -r name
    [ -n "$name" ] && git config --file "$LOCAL" user.name "$name"
fi

if [ -z "$(git config --file "$LOCAL" user.email)" ] && [ -t 0 ]; then
    printf "git user.email: "
    read -r email
    [ -n "$email" ] && git config --file "$LOCAL" user.email "$email"
fi

if [ -z "$(git config --file "$LOCAL" user.email)" ]; then
    echo "Set your identity with:"
    echo "  git config --file ~/.gitconfig.local user.name  'Your Name'"
    echo "  git config --file ~/.gitconfig.local user.email 'you@example.com'"
fi

echo "Install complete"
