#!/bin/sh

DIR="$(cd "$(dirname "$0")" && pwd)"
. "$DIR/../lib/link.sh"

VIMHOME=$HOME/.vim
VIMHOME_WINDOWS=$HOME/vimfiles
VIMPLUG=$VIMHOME/autoload/plug.vim
VIMPLUG_URL=https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}

if ! command -v tsserver >/dev/null 2>&1; then
    echo 'typescript is not installed; coc-tsserver needs it ([sudo] npm i -g typescript)'
fi

if [ -d "$VIMHOME_WINDOWS" ]; then
    rm -Rf "$VIMHOME_WINDOWS"
fi

# vim-plug
if [ ! -f "$VIMPLUG" ]; then
    curl -fLo "$VIMPLUG" --create-dirs "$VIMPLUG_URL"
fi

echo "Creating default directories"
mkdir -p "$HOME/.vimswap" "$VIMHOME/sessions" "$VIMHOME/bundle" "$XDG_CONFIG_HOME"

echo "Linking vim files"
for d in mclinica snippets ftplugin after syntax plugin; do
    link "$DIR/$d" "$VIMHOME/$d"
done
link "$DIR/nvim" "$XDG_CONFIG_HOME/nvim"
link "$DIR/vimrc" "$HOME/.vimrc"

# Install plugins
if command -v nvim >/dev/null 2>&1; then
    nvim --headless +PlugInstall +qa
    if [ ! -d "$XDG_CONFIG_HOME/coc/extensions/node_modules/coc-tsserver" ]; then
        nvim --headless +'CocInstall -sync coc-tsserver' +qa
    fi
else
    vim -es -u "$HOME/.vimrc" +PlugInstall +qa
fi

echo "Install complete"
