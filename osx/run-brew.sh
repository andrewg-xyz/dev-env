#!/bin/zsh

brew trust --formula defenseunicorns/tap/uds
brew trust --formula adembc/tap/lazyssh
brew trust --formula koekeishiya/formulae/yabai
brew trust --formula koekeishiya/formulae/skhd
brew trust --formula chainguard-dev/tap/chainctl

brew update
brew bundle
brew bundle cleanup --force
