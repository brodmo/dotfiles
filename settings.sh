#!/bin/zsh
set -e
cd "$(dirname "$0")"

cp -R "hw/Colemak-DH Umlaut.bundle" "$HOME/Library/Keyboard Layouts/"

# Keyboard
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

# Keyboard Layout
layout='<dict><key>InputSourceKind</key><string>Keyboard Layout</string><key>KeyboardLayout ID</key><integer>-31166</integer><key>KeyboardLayout Name</key><string>Colemak-DH Umlaut</string></dict>'
defaults read com.apple.HIToolbox AppleEnabledInputSources | grep -q 'Colemak-DH Umlaut' ||
  defaults write com.apple.HIToolbox AppleEnabledInputSources -array-add "$layout"
defaults write com.apple.HIToolbox AppleSelectedInputSources -array "$layout"

# 🌐 key does nothing
defaults write com.apple.HIToolbox AppleFnUsageType -int 0

# Trackpad
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# UI
defaults write NSGlobalDomain AppleInterfaceStyle -string Dark
defaults write NSGlobalDomain AppleICUForce24HourTime -bool true
defaults write com.apple.menuextra.clock Show24Hour -bool true
defaults write NSGlobalDomain NSQuitAlwaysKeepsWindows -bool false
defaults write NSGlobalDomain AppleWindowTabbingMode -string always
defaults write NSGlobalDomain com.apple.sound.uiaudio.enabled -int 0
defaults write com.apple.controlcenter "NSStatusItem Visible Bluetooth" -bool true
defaults write com.apple.controlcenter "NSStatusItem Visible NowPlaying" -bool false

# Dock: hidden and never shows up
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 1000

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
