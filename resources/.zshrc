# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="${ZSH_THEME:-robbyrussell}"

# Uncomment the following line to automatically update without prompting.
DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
plugins=(macos)

export BASH_MAX_OUTPUT_LENGTH=15000

# docker desktop install doesn't auto do this....
export PATH=$PATH:/Applications/Docker.app/Contents/Resources/bin

# gh-dash config
export GH_DASH_CONFIG="$HOME/dev-env/resources/gh-dash-config.yaml"

export PATH="$PATH:$HOME/dev-env/bin"

# testing with ttb
export PATH="/Users/andrewgreene/projects/compliance-workspace/tobystoolbox:$PATH"

source $ZSH/oh-my-zsh.sh

# git aliases
alias ga='git add'
alias gc='git commit --verbose'
alias gco='git checkout'
alias glo='git log --oneline --decorate'
alias gst='git status --short --branch'
alias gwt='git worktree'

wt() {
  if [[ "$1" == "list" || "$1" == "ls" || "$1" == "remove" || "$1" == "rm" ]]; then
    worktree-helper "$@"
    return
  fi

  local dir
  dir="$(worktree-helper "$@")" || return
  cd "$dir" || return
}

# k9s
alias m='uds zarf tools monitor --headless'

# codeburn (AI usage) https://github.com/getagentseal/codeburn#quick-start
alias aiu='npx codeburn'

# uds-registry
alias cdr='cd $HOME/projects/registry-is-life'

[[ -f ~/.aliases ]] && source ~/.aliases
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/andrewgreene/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions

# Added by Antigravity
export PATH="/Users/andrewgreene/.antigravity/antigravity/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/andrewgreene/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
export PATH="$HOME/.uds/bin:$PATH"
eval "$(/opt/homebrew/bin/mise activate zsh)"
