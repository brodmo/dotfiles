#!/bin/zsh
set -e
cd "$(dirname "$0")"

if [ ! -f ~/.gitconfig.local ]; then
  read "email?Git email: "
  git config --file ~/.gitconfig.local user.email "$email"
fi

brew bundle
stow --target="$HOME" home

for app in Raycast Hammerspoon Espanso Homerow; do
  open -a $app
done
