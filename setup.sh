#!/bin/bash

set -euo pipefail

# Install tools with Homebrew
brew bundle

# Copy config into home
stow -t "$HOME" ./*/

# Initialise gitleaks hook
pre-commit install

# Install Rustup
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source "$HOME/.cargo/env"

# Install formatter for nu
cargo install --git https://github.com/nushell/nufmt
