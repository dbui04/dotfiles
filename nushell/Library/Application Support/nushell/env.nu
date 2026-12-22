# env.nu
#
# Installed by:
# version = "0.112.2"
#
# Previously, environment variables were typically configured in `env.nu`.
# In general, most configuration can and should be performed in `config.nu`
# or one of the autoload directories.
#
# This file is generated for backwards compatibility for now.
# It is loaded before config.nu and login.nu
#
# See https://www.nushell.sh/book/configuration.html
#
# Also see `help config env` for more options.
#
# You can remove these comments if you want or leave
# them for future reference.
$env.LS_COLORS = "fi=0"
$env.path ++= [
    "/opt/homebrew/bin"
    "~/.local/bin"
    "~/go/bin"
    "~/.orbstack/bin"
]

# $env.SSH_AUTH_SOCK = (
#     $env.home
#     | path join "Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh"
# )

$env.VCPKG_ROOT = ($nu.home-dir | path join "vcpkg")
$env.PATH ++= [$env.VCPKG_ROOT]

$env.PATH = ($env.PATH | prepend "/opt/homebrew/opt/avr-gcc@16/bin")

# zoxide
zoxide init nushell | save -f ~/.zoxide.nu
