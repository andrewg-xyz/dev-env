# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="${ZSH_THEME:-robbyrussell}"

# Uncomment the following line to automatically update without prompting.
DISABLE_UPDATE_PROMPT="true"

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

# Docker CLI completions (must be on fpath before oh-my-zsh runs compinit)
fpath=($HOME/.docker/completions $fpath)

# testing with ttb
export PATH="$HOME/projects/compliance-workspace/tobystoolbox:$PATH"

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

# point kubectl at a kubeconfig file: k-config <file>
k-config() {
  [[ -f "$1" ]] || { echo "usage: k-config <kubeconfig file>" >&2; return 1; }
  export KUBECONFIG="${1:A}"
  echo "KUBECONFIG=$KUBECONFIG"
}

# k9s
alias m='uds zarf tools monitor --headless'

# codeburn (AI usage) https://github.com/getagentseal/codeburn#quick-start
alias aiu='npx codeburn'

# projects
alias cdp='cd $HOME/projects'

[[ -f ~/.aliases ]] && source ~/.aliases

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
export PATH="$HOME/.uds/bin:$PATH"
eval "$(/opt/homebrew/bin/mise activate zsh)"
