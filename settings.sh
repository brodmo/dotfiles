#!/bin/zsh
set -e
cd "$(dirname "$0")"

# Copied once: to update, delete the installed bundle and rerun
[ -d "$HOME/Library/Keyboard Layouts/Colemak-DH Umlaut.bundle" ] ||
  cp -R "hw/Colemak-DH Umlaut.bundle" "$HOME/Library/Keyboard Layouts/"

# Keyboard
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

# 🌐 key does nothing
defaults write com.apple.HIToolbox AppleFnUsageType -int 0

# Trackpad
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# UI
defaults write NSGlobalDomain AppleInterfaceStyle -string Dark
defaults write NSGlobalDomain AppleICUForce24HourTime -bool true
defaults write NSGlobalDomain NSQuitAlwaysKeepsWindows -bool false
defaults write NSGlobalDomain AppleWindowTabbingMode -string always
defaults write NSGlobalDomain com.apple.sound.uiaudio.enabled -int 0

# Dock: hidden, shows after 1 s at the edge
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 1

# Finder
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder NewWindowTarget -string PfLo
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/Downloads/"
defaults write com.apple.finder FXDefaultSearchScope -string SCcf

# Screenshots
defaults write com.apple.screencapture show-thumbnail -bool false

/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
killall Dock Finder SystemUIServer

echo "Log out and back in, then run ./install.sh"
