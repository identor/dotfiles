#!/bin/bash

#
# Install script
#

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DOTFILES_DIR/lib/link.sh"
export DOTFILES_BACKUP_DIR  # one backup folder per run, shared with sub-installers

# apt — shared between ubuntu and debian
config_apt() {
    sudo apt-get update -y
    sudo apt-get install -y \
        build-essential git curl zsh neovim tmux ruby \
        unzip fontconfig xclip

    echo 'Configured apt!'
}

# tmux, see: https://github.com/tmux-plugins/tpm/issues/6#issuecomment-54520698
config_tmux() {
    link "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"
    if [ ! -d ~/.tmux/plugins/tpm ]; then
        git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
    fi

    # start a server but don't attach to it
    tmux start-server
    # create a new session but don't attach to it either
    tmux new-session -d
    # install the plugins
    ~/.tmux/plugins/tpm/scripts/install_plugins.sh
    tmux kill-server

    echo 'Configured tmux!'
}

# git
config_git() {
    sh $DOTFILES_DIR/git/install.sh
    echo 'Configured git!'
}

# iTerm2 (macOS)
config_iterm2() {
    sh $DOTFILES_DIR/iterm2/install.sh
    echo 'Configured iTerm2!'
}

# systemd
config_systemd() {
    systemd_dir="$HOME/.config/systemd/user"
    mkdir -p $systemd_dir
    cp $DOTFILES_DIR/systemd/*.service $systemd_dir/

    echo 'Configured systemd!'
}

# zsh + oh-my-zsh
config_zsh() {
    sh $DOTFILES_DIR/zsh/install.sh
    echo 'Configured zsh!'
}

# vim/neovim
config_vim() {
    sh $DOTFILES_DIR/vim/install.sh
    echo 'Configured vim!'
}

# ubuntu 24.04
config_ubuntu() {
    config_apt
    config_systemd
    config_git
    config_tmux
    config_zsh
    config_vim

    echo 'Configured ubuntu!'
}

# debian 13 (trixie) — same base as ubuntu, no universe repo needed
config_debian() {
    config_apt
    config_systemd
    config_git
    config_tmux
    config_zsh
    config_vim

    # Set zsh as default shell
    if [ "$SHELL" != "$(which zsh)" ]; then
        chsh -s $(which zsh)
        echo 'Default shell set to zsh — re-login to apply'
    fi

    echo 'Configured debian!'
}

# macOS — needs Homebrew (https://brew.sh)
config_macos() {
    if ! command -v brew >/dev/null 2>&1; then
        for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
            [ -x $b ] && eval "$($b shellenv)"
        done
    fi
    if ! command -v brew >/dev/null 2>&1; then
        echo 'Homebrew is required. Install it first:'
        echo '  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
        exit 1
    fi

    brew bundle --file="$DOTFILES_DIR/Brewfile"

    config_git
    config_tmux
    config_zsh
    config_vim
    config_iterm2

    echo 'Configured macOS!'
}

# Individual targets: ./install.sh git tmux zsh vim
for target in "$@"; do
    case $target in
        git|tmux|zsh|vim|iterm2) config_$target ;;
    esac
done

if [[ $@ == *"macos"* ]]; then
    config_macos
fi

if [[ $@ == *"ubuntu"* ]]; then
    config_ubuntu
fi

if [[ $@ == *"debian"* ]]; then
    config_debian
fi

if [[ $@ == *"gem"* ]]; then
    gem install --user-install coderay rouge highlight
fi

