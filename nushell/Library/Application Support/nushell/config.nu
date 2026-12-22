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

# Tailscale
alias tailscale = /Applications/Tailscale.app/Contents/MacOS/Tailscale

# Brew's gcc aliases
def --wrapped gcc [...args] {
    let cc = glob "/opt/homebrew/opt/gcc/bin/gcc-[0-9]*" | first
    ^$cc ...$args
}

# Brew's g++ aliases
def --wrapped g++ [...args] {
    let cxx = glob "/opt/homebrew/opt/gcc/bin/g++-[0-9]*" | first
    ^$cxx ...$args
}

$env.config.show_banner = false
$env.config.edit_mode = "vi"

$env.EDITOR = "nvim"
$env.VISUAL = "nvim"

# Cargo
source "~/.cargo/env.nu"

# zoxide
source ~/.zoxide.nu
