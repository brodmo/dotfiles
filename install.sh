#!/bin/zsh
set -e
cd "$(dirname "$0")"

if [ ! -f ~/.gitconfig.local ]; then
  read "email?Git email: "
  git config --file ~/.gitconfig.local user.email "$email"
fi

if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

brew bundle
stow --target="$HOME" home

for app in Raycast Hammerspoon Espanso Homerow; do
  open -a $app
done
