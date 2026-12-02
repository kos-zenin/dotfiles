# Host packages for a "VS Code + devcontainers" laptop.
# Languages, databases and build libraries live in each project's devcontainer instead.

# --- Core -------------------------------------------------------------------
brew "git"
brew "git-filter-repo"
brew "libpq"            # psql client only, to reach container or remote databases
brew "wget"
brew "mise"             # language versions for anything run on the host
brew "zsh-autosuggestions"

# --- Cloud / service CLIs (could also move into devcontainer features) --------
brew "awscli"
brew "stripe/stripe-cli/stripe"
brew "heroku/brew/heroku"
brew "hashicorp/tap/terraform"
brew "act"              # run GitHub Actions locally (uses the container runtime)
cask "ngrok"

# --- Containers and editor ----------------------------------------------------
cask "orbstack"         # replaces Docker Desktop: lighter, faster mounts, same `docker` CLI
# cask "docker-desktop" # if you'd rather stay on Docker Desktop
cask "visual-studio-code"
cask "iterm2"
cask "font-martian-mono"

# --- Communication --------------------------------------------------------------
cask "telegram"
cask "whatsapp"
cask "viber"

# --- Office -------------------------------------------------------------------
cask "microsoft-word"
cask "microsoft-excel"
cask "libreoffice"

# --- Security and VPN -----------------------------------------------------------
cask "proton-pass"
cask "surfshark"
cask "openvpn-connect"
# WireGuard is App Store only: install it from the App Store (or add `mas`).

# --- Media and personal ---------------------------------------------------------
cask "spotify"
cask "vlc"
