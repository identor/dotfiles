# dotfiles

Configs for **git**, **vim/neovim**, **tmux** and **zsh** (plus a few extras).

Files are **symlinked** into `$HOME`, so editing them here takes effect
immediately. Anything already in the way is moved to
`~/.dotfiles-backup/<timestamp>/` first — nothing is overwritten.

## Install

```sh
git clone <this repo> ~/dotfiles && cd ~/dotfiles

./install.sh macos      # brew bundle + git, tmux, zsh, vim (needs Homebrew)
./install.sh ubuntu     # apt + systemd + the same
./install.sh debian

./install.sh git vim    # or just the pieces you want: git | tmux | zsh | vim | iterm2
```

On macOS, install [Homebrew](https://brew.sh) first; packages are listed in
[`Brewfile`](Brewfile).

## What goes where

| Repo                     | Linked to                                   |
| ------------------------ | ------------------------------------------- |
| `git/gitconfig`          | `~/.gitconfig`                              |
| `git/gitignore_global`   | `~/.gitignore_global`                       |
| `zsh/zshrc`              | `~/.zshrc` (oh-my-zsh, theme `gnzh`)        |
| `tmux/tmux.conf`         | `~/.tmux.conf` (plugins via tpm)            |
| `vim/vimrc`              | `~/.vimrc` (plugins via vim-plug)           |
| `vim/{plugin,ftplugin,…}`| `~/.vim/…`                                  |
| `vim/nvim`               | `~/.config/nvim` (sources `~/.vimrc`)       |
| `iterm2/SolarizedLight.json` | iTerm2 `DynamicProfiles/`, set as default profile |

## Local, uncommitted overrides

| File                  | Use for                                       |
| --------------------- | --------------------------------------------- |
| `~/.gitconfig.local`  | `user.name`, `user.email`, signing key        |
| `~/.zshrc.local`      | machine-specific env, aliases                 |
| `~/.tmux.conf.local`  | machine-specific tmux tweaks                  |
| `~/.env/secret`       | secrets sourced by zshrc                      |

`git/install.sh` prompts for your name and email and writes them to
`~/.gitconfig.local`.
