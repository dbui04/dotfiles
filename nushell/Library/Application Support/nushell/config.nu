# config.nu
#
# Installed by:
# version = "0.112.2"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R

alias gcc = gcc-15

# Prefer running AI agents in Docker Sandboxes
alias codex = sbx run codex
alias pi = sbx run pi --kit ~/.config/sbx/pi/ # Disable for now because Codex OAuth doesn't work for Pi yet (a sbx bug, see https://github.com/docker/sbx-releases/issues/160) 

$env.config.show_banner = false

$env.EDITOR = "nvim"
$env.VISUAL = "nvim"

# Cargo
source "~/.cargo/env.nu"

# zoxide
source ~/.zoxide.nu
