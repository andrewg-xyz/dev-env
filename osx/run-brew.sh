#!/bin/zsh
set -euo pipefail

brewfile="${0:A:h}/Brewfile"

# Third-party tap formulae/casks must be trusted before Homebrew will load them
brew trust --formula defenseunicorns/tap/uds
brew trust --formula adembc/tap/lazyssh
brew trust --cask chainguard-dev/tap/chainctl

brew update
brew bundle --file="$brewfile"
brew bundle cleanup --force --file="$brewfile"
