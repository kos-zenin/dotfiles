# dotfiles

macOS setup for a "VS Code + devcontainers" workflow: the host keeps an editor, a container
runtime and a few CLIs. Languages, databases and build libraries live in each project's
devcontainer.

## Install

```sh
git clone git@github.com:kos-zenin/dotfiles.git ~/projects/dotfiles
cd ~/projects/dotfiles && ./main.sh
```

`main.sh` installs Xcode CLT and Homebrew, then runs `make all`:

| target        | does                                                             |
|---------------|------------------------------------------------------------------|
| `make brew`   | `brew bundle` from `Brewfile`                                     |
| `make omz`    | installs oh-my-zsh, keeping the linked `.zshrc`                  |
| `make link`   | `./install.sh`: symlinks `files/*` into `$HOME`, backing up anything it replaces |
| `make vscode` | installs host extensions from `files/vscode/extensions.txt`      |
| `make macos`  | `./macos.sh`: keyboard, trackpad, Finder and Dock preferences    |
| `make dump`   | diff installed packages against `Brewfile`                       |

### Inside devcontainers

`files/vscode/settings.json` sets `dotfiles.repository`, so VS Code clones this repo into every
devcontainer and runs `install.sh` there. In a container it links only zsh and git config. The
SSH agent is forwarded into the container, so `ssh-use <name>` on the host picks the key git
uses inside it.

`devcontainer/base/devcontainer.json` is a starting point to copy into a project's
`.devcontainer/`. It sets up zsh, oh-my-zsh, zsh-autosuggestions and mise, and keeps shell
history in a volume that survives rebuilds. Add the project's language versions, services (via
`dockerComposeFile`) and apt packages on top.

## Conventions

- **Languages on the host**: mise only (it reads `.ruby-version`, `.nvmrc` and `.python-version`).
  rbenv, nvm and pyenv aren't used.
- **Databases, services, build libraries**: in devcontainers or compose, never in Homebrew.
- **SSH**: no global `ForwardAgent` or `+ssh-rsa`. Enable them per host in `~/.ssh/config.d/*`.

## What's in `files/`

| path                     | linked to                                    |
|--------------------------|----------------------------------------------|
| `zsh/zshrc`, `zprofile`  | `~/.zshrc`, `~/.zprofile`                    |
| `git/gitconfig`          | `~/.gitconfig` (includes `~/.gitconfig.local`) |
| `git/ignore`             | `~/.config/git/ignore`                       |
| `gem/gemrc`              | `~/.gemrc` (skip gem documentation)          |
| `ssh/config`             | `~/.ssh/config` (includes `~/.ssh/config.d/*`) |
| `vscode/settings.json`   | VS Code user settings                        |
| `iterm2/`                | iTerm2 "load settings from custom folder"    |

## Not in this repo

- `~/sshkeys/*` and `~/.ssh/id_*` private keys
- `~/.ssh/config.d/*`
- `~/.aws/`, `docker login`
- `~/.zsh_history`
- `~/.zshrc.local` and `~/.gitconfig.local` for machine-specific settings

