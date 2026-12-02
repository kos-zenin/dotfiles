#!/usr/bin/env bash
# Symlinks config into $HOME. Safe to re-run.
#
# Runs in two places:
#   - on the macOS host (called by main.sh / `make link`)
#   - inside every devcontainer, run by VS Code via the `dotfiles.*` settings
# Inside a container only shell and git config are linked.

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FILES="$DOTFILES/files"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d%H%M%S)"

link() {
  local src="$FILES/$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    mkdir -p "$BACKUP"
    mv "$dest" "$BACKUP/"
    echo "backed up $dest -> $BACKUP/"
  fi
  ln -sfn "$src" "$dest"
  echo "linked $dest"
}

# --- Everywhere (host and containers) -------------------------------------------
link zsh/zshrc     "$HOME/.zshrc"
link zsh/zprofile  "$HOME/.zprofile"
link git/gitconfig "$HOME/.gitconfig"
link git/ignore    "$HOME/.config/git/ignore"
link gem/gemrc     "$HOME/.gemrc"

[[ "$(uname -s)" == "Darwin" ]] || exit 0

# --- macOS host only --------------------------------------------------------------
mkdir -p "$HOME/.ssh/config.d" && chmod 700 "$HOME/.ssh"
link ssh/config        "$HOME/.ssh/config"
link vscode/settings.json "$HOME/Library/Application Support/Code/User/settings.json"

# iTerm2 reads (and saves) its settings from files/iterm2 in this repo
defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$FILES/iterm2"
defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
echo "iTerm2 settings folder -> $FILES/iterm2"
