.DEFAULT_GOAL := help

.PHONY: all
all: brew brew-min brew-font brew-update ohmyzsh ohmyzsh-plugins dotfiles ## Set up the development environment.

.PHONY: brew
brew: ## Install Homebrew. 
	if [ ! -d /opt/homebrew ]; then \
		/bin/bash -c "$$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"; \
	else \
		echo "Brew already installed."; \
	fi;

.PHONY: brew-min
brew-min: brew ## Install minimal development environment.
	brew install git 
	brew install git-delta
	brew install lazygit
	brew install eza 
	brew install fzf
	brew install zoxide
	brew install atuin
	brew install ghostty
	brew install neovim 
	brew install starship
	brew install backlog-md

.PHONY: brew-font
brew-font: brew ## Install fonts via Homebrew.
	brew install --cask font-jetbrains-mono-nerd-font

.PHONY: brew-update
brew-update: brew ## Update Homebrew and all installed packages.
	brew update
	brew upgrade

.PHONY: dotfiles
dotfiles: ## Link the dotfiles.
	mkdir -p $(HOME)/.config
	ln -sfn $(CURDIR)/zshrc $(HOME)/.zshrc;
	ln -sfn $(CURDIR)/zsh $(HOME)/.zsh;
	ln -sfn $(CURDIR)/gitconfig $(HOME)/.gitconfig;
	ln -sfn $(CURDIR)/gitignore $(HOME)/.gitignore;
	ln -sfn $(CURDIR)/ghostty $(HOME)/.config/ghostty;
	ln -sfn $(CURDIR)/nvim $(HOME)/.config/nvim;
	ln -sfn $(CURDIR)/starship.toml $(HOME)/.config/starship.toml;
	ln -sfn $(CURDIR)/hushlogin $(HOME)/.hushlogin;

.PHONY: ohmyzsh
ohmyzsh: ## Install Oh My Zsh.
	if [ ! -d $(HOME)/.oh-my-zsh ]; then \
		curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh | RUNZSH=no CHSH=no KEEP_ZSHRC=yes bash; \
	fi;

.PHONY: ohmyzsh-plugins
ohmyzsh-plugins: ohmyzsh ## Install Oh My Zsh plugins.
	if [ ! -d "$(HOME)/.oh-my-zsh/custom/plugins/zsh-autosuggestions" ]; then \
		git clone https://github.com/zsh-users/zsh-autosuggestions $(HOME)/.oh-my-zsh/custom/plugins/zsh-autosuggestions; \
	fi;
	if [ ! -d "$(HOME)/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting" ]; then \
		git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $(HOME)/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting; \
	fi;

.PHONY: help
help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'
