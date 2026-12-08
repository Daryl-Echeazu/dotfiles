#!/bin/bash
# macOS settings worth carrying to a new Mac. Run once: bash ~/dotfiles/macos/defaults.sh
# Keyboard changes need a logout/login; Finder and screenshot changes apply after the restarts below.

# Keyboard: fast repeat, short delay, and hold-to-repeat instead of the accent popup (vim/arrow navigation).
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Screenshots: into ~/Pictures/Screenshots instead of the Desktop, no window shadow.
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture disable-shadow -bool true

# Finder: show extensions, path bar, status bar, list view, search the current folder, no .DS_Store on network/USB.
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Dock: already auto-hidden; make it appear instantly.
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.3

# Don't auto-correct or auto-capitalize in text fields (code, chat).
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

killall Finder Dock SystemUIServer 2>/dev/null
echo "Done. Log out and back in for the keyboard settings."
