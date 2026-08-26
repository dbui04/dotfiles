This repository contains the configurations for apps and tools that I use
everyday, as well as a list of important packages that can be installed with
Homebrew. The main purpose of this repo is to provide unified control over
different app/tool configurations, along with easy migration to new machines.

# How to use

1. Clone this repo to `~/.dotfiles`

1. Run all setup (only need to run once)

```sh
bash setup.sh
```

# Commands

1. Install necessary packages (specified in the `Brewfile`):

```sh
brew bundle
```

2. Create symlinks for configurations in the home folder with `stow`:

- To create symlinks for all configurations:

```sh
stow -t ~ ./*/
# -t sets the target destination ($HOME in this case). Without this option, stow will by default deploy to the current parent folder.
```

- To selectively create symlinks for some configurations:

```sh
stow -t ~ nvim ghostty # Create symlinks for nvim and ghostty only
```

- If don't want to deploy a config anymore:

```sh
stow -D -t ~ nvim # Remove the symlink only, not the files in this repo
```

# How to update this repo

**`pre-commit install` must be run once after this repo is cloned, before any further commit.**

1. The `Brewfile`

- Must always add a comment after each package to clearly show intention (i.e.
  why this package is necessary).

2. The configurations

- In the repo's root directory, create a folder named after the app/tool (e.g.
  nvim). The content of the folder is what `stow` will sym-link to the
  destination.
- Example:

```
~/.config/nvim            -> ~/.dotfiles/nvim/.config/nvim
~/.config/ghostty/config  -> ~/.dotfiles/ghostty/.config/ghostty/config
```
