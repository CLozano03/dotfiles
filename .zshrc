#!/bin/sh

if [[ -z "$TMUX" && -z "$HERDR_ENV" && -z "$NO_TMUX" ]]; then
  tmux new-session -A -s main
fi
alias hd='NO_TMUX=1 herdr'

# Shortcut to this dotfiles path is $DOTFILES
export DOTFILES="${HOME}/dotfiles"
export XDG_CONFIG_HOME="${HOME}/.config"
export ZSH_CONFIG="${XDG_CONFIG_HOME}/zsh"
export PATH="${PATH}:${HOME}/.local/bin"
export CACHE_DIR="${HOME}/.cache"

export VI_MODE=1 # 1 if using vim mode. Loaded in config.zsh

# Installing (if not) and loading Zinit, a plugin manager for zsh
# Dir to store zinit configuration
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-completions
zinit light Aloxaf/fzf-tab
zinit snippet OMZP::git
zinit snippet OMZP::archlinux
zinit snippet OMZP::command-not-found

autoload -Uz compinit && compinit -d ~/.zcompdump

# Bracketed paste support
autoload -Uz bracketed-paste-magic
zle -N bracketed-paste bracketed-paste-magic
typeset -gA zle_bracketed_paste
zle_highlight=(paste:none)

# To make use of `cd -<TAB>` to navigate to recently visited directories
zinit cdreplay -q

# Aliases
if [ -f "${ZSH_CONFIG}/private_aliases.zsh" ]; then
  source "${ZSH_CONFIG}/private_aliases.zsh" # Private aliasees
fi
source "${ZSH_CONFIG}/aliases.zsh" # General aliases
source "${ZSH_CONFIG}/config.zsh"

unalias zi 2>/dev/null
eval "$(zoxide init zsh)"                                            # zoxide for better cd navigation
eval "$(fzf --zsh)"                                                  # fuzzyfinder
eval "$(oh-my-posh init zsh --config $ZSH_CONFIG/ohmyposh/zen.toml)" # Prompt

# `fzf --zsh` re-binds TAB to its own fzf-completion widget; restore fzf-tab
bindkey -M emacs '^I' fzf-tab-complete
bindkey -M viins '^I' fzf-tab-complete


# opencode
export PATH=/home/cesar/.opencode/bin:$PATH

export PATH="/home/cesar/go/bin:$PATH"
