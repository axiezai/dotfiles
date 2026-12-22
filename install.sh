# Brew
# echo "Installing homebrew"
# /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile

# eval "$(/opt/homebrew/bin/brew shellenv)"

# brew install git
brew install thefuck
brew install ripgrep
brew install tree
brew install imagemagick
brew install tldr 

# rbenv setup:
# brew install rbenv
# rbenv init

brew install fzf

# JVM manager Coursier
# use brew for might be better?
# brew install coursier/formulas/coursier
# cs setup

# Rust
# echo "Install rust"
# curl --proto '=https' --tlsv1.2 https://sh.rustup.rs -sSf | sh

# use uv for python going forward

# Terminal / prompt (ghostty + starship; fish is installed via fish/install_fish.sh)
brew install --cask --appdir="~/Applications" ghostty
brew install starship
