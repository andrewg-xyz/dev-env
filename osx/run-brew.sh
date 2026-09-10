#!/bin/zsh

brew trust --formula defenseunicorns/tap/uds
brew trust --formula adembc/tap/lazyssh
brew trust --formula koekeishiya/formulae/yabai
brew trust --formula koekeishiya/formulae/skhd

brew update
brew bundle
brew bundle cleanup --force
