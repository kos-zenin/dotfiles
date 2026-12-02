#!/usr/bin/env bash
# Fresh macOS laptop bootstrap. Run from a checkout of this repo:
#   ./main.sh
set -euo pipefail

cd "$(dirname "$0")"

if ! xcode-select -p >/dev/null 2>&1; then
  echo "Installing Xcode Command Line Tools (re-run this script when it finishes)"
  xcode-select --install
  exit 0
fi

if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

make all

cat <<'EOF'

Done. Manual steps left (secrets are never in this repo):
  - copy ~/sshkeys/ over securely, then: ssh-use fonix
  - aws configure (or copy ~/.aws/), then log in to ECR
  - copy ~/.zsh_history if you want your shell history
  - open OrbStack once so the docker CLI is available
EOF
