#!/bin/zsh
# Usage: ./configure.sh [--network]
#   --network: also update /etc/hosts and ~/.ssh/config from resources/buzzbert/
set -euo pipefail

if [[ "$(uname)" != "Darwin" ]]; then
  echo "Unsupported operating system"
  exit 1
fi

network=false
[[ "${1:-}" == "--network" || "${1:-}" == "true" ]] && network=true

repo="${0:A:h}"
private="$repo/resources/buzzbert"

echo "Checking for Homebrew..."
if ! command -v brew >/dev/null 2>&1; then
  if [[ ! -x /opt/homebrew/bin/brew ]]; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  if ! grep -qs 'brew shellenv' ~/.zprofile; then
    echo '# Set PATH, MANPATH, etc., for Homebrew.' >> ~/.zprofile
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
  fi
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  echo "...Homebrew already installed"
fi

echo "Updating using Homebrew..."
"$repo/osx/run-brew.sh"

echo "Checking for oh-my-zsh..."
if [[ ! -d ~/.oh-my-zsh ]]; then
  # KEEP_ZSHRC: our .zshrc is linked below; RUNZSH=no: don't drop into a new shell mid-script
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "...oh-my-zsh already installed"
fi

# link <source relative to repo> <destination>
# Existing regular files are moved aside to <dest>.bak, never deleted.
link() {
  local src="$repo/$1" dest="$2"
  if [[ ! -e "$src" ]]; then
    echo "...skipping $dest ($1 not found)"
    return
  fi
  mkdir -p "${dest:h}"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    mv "$dest" "$dest.bak"
    echo "...moved existing $dest to $dest.bak"
  fi
  ln -sfn "$src" "$dest"
  echo "...linked $dest"
}

echo "Linking dotfiles..."
link resources/init.lua           ~/.hammerspoon/init.lua
link resources/.gitconfig         ~/.gitconfig
link resources/buzzbert/.aliases  ~/.aliases

# ~/.zshrc is a real file that sources the repo's, not a symlink: installers
# (Claude Code, Docker, pnpm...) append to or rewrite ~/.zshrc, which breaks a link.
zsh_source="source \"$repo/resources/.zshrc\""
if ! grep -qsxF "$zsh_source" ~/.zshrc; then
  if [[ -L ~/.zshrc ]]; then
    rm ~/.zshrc
  elif [[ -e ~/.zshrc ]]; then
    mv ~/.zshrc ~/.zshrc.bak
    echo "...moved existing ~/.zshrc to ~/.zshrc.bak"
  fi
  printf '%s\n%s\n' "# Shell config lives in dev-env; installers may append below." "$zsh_source" > ~/.zshrc
  echo "...wrote ~/.zshrc (sources $repo/resources/.zshrc)"
else
  echo "...~/.zshrc already sources the repo"
fi

echo "Starting Hammerspoon..."
open -a Hammerspoon  # init.lua enables launch at login
echo "...grant Accessibility if prompted: System Settings > Privacy & Security > Accessibility"

echo "Checking git identity..."
if [[ ! -f ~/.gitconfig.private ]]; then
  "$repo/bin/git-setup"
else
  echo "...~/.gitconfig.private exists (run bin/git-setup to change it)"
fi

if [[ "$network" == true ]]; then
  echo "Updating /etc/hosts and ssh config..."
  if [[ -f "$private/hosts" ]]; then
    head="### BEGIN GENERATED CONTENT (unique-spiderman)"
    tail="### END GENERATED CONTENT"
    sudo sed -i.bak "/$head/,/$tail/d" /etc/hosts
    printf '%s\n%s\n%s\n' "$head" "$(cat "$private/hosts")" "$tail" | sudo tee -a /etc/hosts >/dev/null
    echo "...updated /etc/hosts"
  else
    echo "...no $private/hosts, skipping"
  fi
  if [[ -f "$private/config" ]]; then
    mkdir -p ~/.ssh && chmod 700 ~/.ssh
    cp -f "$private/config" ~/.ssh/config
    echo "...updated ~/.ssh/config"
  else
    echo "...no $private/config, skipping"
  fi
fi

echo "\nHappy Developing!!!"
