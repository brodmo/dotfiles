#!/bin/zsh
set -e
cd "$(dirname "$0")"

if [ ! -f ~/.gitconfig.local ]; then
  read "email?Git email: "
  git config --file ~/.gitconfig.local user.email "$email"
fi

brew bundle
stow --target="$HOME" home

# Free ⌘Space for Raycast
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 \
  '<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>65535</integer><integer>49</integer><integer>1048576</integer></array><key>type</key><string>standard</string></dict></dict>'
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u

for app in Raycast Hammerspoon Espanso Homerow Thaw; do
  open -a $app
done
