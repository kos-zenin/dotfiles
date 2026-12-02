#!/usr/bin/env bash
# macOS preferences, captured from the current setup. Safe to re-run.
set -euo pipefail

# --- Keyboard ---------------------------------------------------------------
defaults write -g KeyRepeat -int 2
defaults write -g InitialKeyRepeat -int 15
defaults write -g AppleKeyboardUIMode -int 2            # Tab moves focus between all controls

# --- Keyboard shortcuts (System Settings > Keyboard > Keyboard Shortcuts) ----
hotkey() { # id enabled ascii keycode modifiers
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$1" \
    "<dict><key>enabled</key><$2/><key>value</key><dict><key>parameters</key><array><integer>$3</integer><integer>$4</integer><integer>$5</integer></array><key>type</key><string>standard</string></dict></dict>"
}
# Screenshots: ⌘⇧3 / ⌘⇧4 copy to clipboard instead of saving a file
hotkey 28 false 51 20 1179648   # save screen to file        (off)
hotkey 29 true  51 20 1179648   # copy screen to clipboard   ⌘⇧3
hotkey 30 false 52 21 1179648   # save selection to file     (off)
hotkey 31 true  52 21 1179648   # copy selection to clipboard ⌘⇧4
# Input sources: ^Space / ^⌥Space switching off
hotkey 60 false 32 49 262144    # select previous input source
hotkey 61 false 32 49 786432    # select next input source
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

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
