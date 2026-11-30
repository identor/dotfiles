#!/bin/sh

DIR="$(cd "$(dirname "$0")" && pwd)"
. "$DIR/../lib/link.sh"

# Install oh-my-zsh from github (unattended: don't touch .zshrc, don't exec zsh)
if ! [ -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
        sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

K_ALIAS_HOME=$HOME/.kubectl_aliases
# Install kubectl-aliases
if ! [ -f "$K_ALIAS_HOME" ]; then
  curl -fsSL https://raw.githubusercontent.com/ahmetb/kubectl-aliases/master/.kubectl_aliases -o "$K_ALIAS_HOME"
fi

echo "Linking zshrc"
link "$DIR/zshrc" "$HOME/.zshrc"

# Ensure ~/.zshenv sources ~/.profile in emulation mode
if ! grep -q '\$HOME/.profile' "$HOME/.zshenv" 2>/dev/null; then
  echo "Setting up ~/.zshenv to source ~/.profile"
  cat >> "$HOME/.zshenv" << 'EOF'
if [ -f "$HOME/.profile" ]; then
    emulate sh -c "source \"$HOME/.profile\""
fi
EOF
fi

echo "Install complete"
