#!/bin/bash

set -euo pipefail

# Install tools with Homebrew
brew bundle

# Copy config into home
stow -t "$HOME" nvim ghostty nushell ssh

# Install latexmk as required by vimtex for continuous compilation
sudo tlmgr update --self
sudo tlmgr install latexmk

# Install Rustup
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source "$HOME/.cargo/env"

# Install formatter for nu
cargo install --git https://github.com/nushell/nufmt

# Neovim additional setup
## Bloocky calendar sync setup
read -r -p "Apple ID email: " ICLOUD_EMAIL

SECRETS_FILE="$HOME/.config/nvim/lua/secrets.lua"

cat >"$SECRETS_FILE" <<EOF
return {
  icloud_email = "${ICLOUD_EMAIL}",
}
EOF

chmod 600 "$SECRETS_FILE"
unset ICLOUD_EMAIL

echo "Enter Bloocky iCloud app-specific password:"
security add-generic-password \
  -a "bloocky" \
  -s "bloocky-icloud" \
  -U \
  -w
