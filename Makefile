.PHONY: all brew omz link vscode macos dump

all: brew omz link vscode macos

macos:
	./macos.sh

brew:
	brew bundle --file=Brewfile

omz:
	[ -d "$$HOME/.oh-my-zsh" ] || RUNZSH=no KEEP_ZSHRC=yes sh -c "$$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

link:
	./install.sh

vscode:
	grep -v '^#' files/vscode/extensions.txt | xargs -n1 code --install-extension

# Compare what's installed now against the Brewfile
dump:
	brew bundle dump --file=- --describe | diff Brewfile - || true
