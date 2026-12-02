#!/usr/bin/env bash
# macOS preferences, captured from the current setup. Safe to re-run.
set -euo pipefail

# --- Keyboard ---------------------------------------------------------------
defaults write -g KeyRepeat -int 2
defaults write -g InitialKeyRepeat -int 15
defaults write -g AppleKeyboardUIMode -int 2            # Tab moves focus between all controls

# --- Trackpad ---------------------------------------------------------------
defaults write -g com.apple.trackpad.scaling -float 0.875
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true                 # tap to click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true

# --- Finder -----------------------------------------------------------------
defaults write -g AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string clmv                    # column view
defaults write com.apple.finder NewWindowTarget -string PfLo
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/Downloads/"

# --- Dock -------------------------------------------------------------------
defaults write com.apple.dock autohide -bool false
defaults write com.apple.dock tilesize -int 42
defaults write com.apple.dock orientation -string left
defaults write com.apple.dock show-recents -bool false

killall Finder Dock 2>/dev/null || true
echo "Done. Keyboard and trackpad changes apply after logging out and back in."
