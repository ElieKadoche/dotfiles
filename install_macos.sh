#!/bin/zsh
#
echo "MACOS INSTALLATION SCRIPT"

# General
# ------------------------------------------

echo "Configuring system..."

# Command line tools
xcode-select --install

# Rosetta 2
sudo softwareupdate --install-rosetta

# Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Make brew available
eval "$(/opt/homebrew/bin/brew shellenv)"

# Brew packages
# ------------------------------------------

echo "Installing packages..."

# Check Python with system version
brew install python3

# Install Brew packages
brew install bash-language-server
brew install biber
brew install bibtex-tidy
brew install clang-format
brew install cmake
brew install coreutils
brew install curl
brew install dos2unix
brew install ffmpeg
brew install fzf
brew install gcc
brew install gh
brew install ghostscript
brew install git
brew install gnu-sed
brew install gnupg
brew install htop
brew install imagemagick
brew install jpeg-turbo
brew install katago
brew install languagetool
brew install ltex-ls-plus
brew install lua
brew install lua-language-server
brew install mpv
brew install ncdu
brew install neovim
brew install nmap
brew install node
brew install ocrmypdf
brew install ollama
brew install opencode
brew install openjdk
brew install openssh
brew install pandoc
brew install pwgen
brew install rsync
brew install ruby
brew install rust
brew install scrcpy
brew install screen
brew install shfmt
brew install stylua
brew install swig
brew install tesseract
brew install tex-fmt
brew install texlab
brew install tlrc
brew install tmux
brew install tor
brew install transmission-cli
brew install tree
brew install tree-sitter
brew install tree-sitter-cli
brew install typos-cli
brew install uv
brew install watch
brew install wget
brew install xclip

# Install Brew cask packages
brew install --cask adobe-acrobat-reader
brew install --cask android-platform-tools
brew install --cask audacity
brew install --cask discord
brew install --cask firefox
brew install --cask google-chrome
brew install --cask gopanda
brew install --cask inkscape
brew install --cask keepassxc
brew install --cask libreoffice
brew install --cask lightcraft
brew install --cask openmtp
brew install --cask sabaki
brew install --cask skim
brew install --cask tor-browser
brew install --cask transmission
brew install --cask vlc

# Install fonts
brew install --cask font-fira-code
brew install --cask font-source-sans-pro

# LaTeX
# brew install texlive
brew install --cask mactex

# System configuration
# ------------------------------------------

echo "Configuring MacOS..."

# Change default parameters
defaults write -g NSAutomaticWindowAnimationsEnabled -bool false
defaults write -g QLPanelAnimationDuration -float 0
defaults write com.apple.dock launchanim -bool false
defaults write com.apple.finder AppleShowAllFiles YES
defaults write com.apple.finder DisableAllAnimations -bool true
defaults write com.apple.finder QuitMenuItem -bool YES
defaults write com.apple.screencapture location ~/Downloads

# Apple foundation models
sudo fm license

# Launch common script
./install_common.sh

# Others
# Install https://github.com/textext/textext/releases
# python setup.py --pdflatex-executable=$(which lualatex) --skip-requirements-check
