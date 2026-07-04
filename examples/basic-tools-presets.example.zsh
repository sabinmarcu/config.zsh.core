#!/usr/bin/env zsh

# Base ~/.zshrc example with local tools/plugins arrays.
# Copy this to ~/.zshrc and adjust values.

# Optional startup flags.
# export ZSH_CUSTOM_UPDATE=true
# export ZSH_DEBUG=true
# export ZSH_DEBUG='tools:'

# Optional proto defaults used in update mode.
export PROTO_DEFAULT_VERSION_NODE='lts'
export PROTO_DEFAULT_VERSION_YARN='latest'
export PROTO_DEFAULT_VERSION_NEOVIM='stable'

# Small tools/plugins examples.
typeset -gA tools
tools=(
  rg ripgrep
  fd fd
  bat bat
  jq jq
  atuin atuin
)

typeset -ga plugins
plugins=(
  'willghatch/zsh-saneopt'
  'zsh-users/zsh-autosuggestions'
  'zsh-users/zsh-syntax-highlighting'
  'romkatv/powerlevel10k'
  'atuinsh/atuin'
)

source "$HOME/.config/zsh/init.zsh"
