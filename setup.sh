#!/bin/bash

# Install tools with Homebrew
brew bundle

# Copy config into home
stow -t ~ nvim ghostty nushell ssh

# Install latexmk as required by vimtex for continuous compilation
sudo tlmgr update --self
sudo tlmgr install latexmk

# Install Rustup
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Install formatter for nu
cargo install --git https://github.com/nushell/nufmt
