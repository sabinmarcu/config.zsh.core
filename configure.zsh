#!/usr/bin/env zsh

local XDG_CUSTOM_HOME=${XDG_CUSTOM_HOME:-"$HOME/.config"}
export ZSH_CUSTOM=${ZSH_CUSTOM:-"$XDG_CUSTOM_HOME/zsh"}
local ZSH_RC="$HOME/.zshrc"
local ZSH_INIT="$ZSH_CUSTOM/init.zsh"

function warn() {
  echo "\033[33m⚠ ${@}\033[0m"
}

function info() {
  echo "\033[34m ${@}\033[0m"
}

function success() {
  echo "\033[32m✓ ${@}\033[0m"
}

echo $(info Linking config)

function fail() {
  echo $(warn "$@")
  return 1
}

function backup_path() {
  local path="$1"
  if [ -e "$path" ] || [ -L "$path" ]; then
    local backup="${path}.old"
    if [ -e "$backup" ] || [ -L "$backup" ]; then
      backup="${path}.old.$(date +%s)"
    fi
    echo $(warn "$path exists. Saving to $backup")
    mv "$path" "$backup"
  fi
}

if ! [ -f "$ZSH_INIT" ]; then
  fail "Missing init file at $ZSH_INIT. Clone/install the repo first."
  exit 1
fi

if [ -e "$ZSH_RC" ] && [ "$ZSH_RC" -ef "$ZSH_INIT" ]; then
  echo $(success "Config already linked")
else
  backup_path "$ZSH_RC"
  ln -s "$ZSH_INIT" "$ZSH_RC"
  echo $(success Linked config)
fi

echo $(info Starting first run)
if ZSH_CUSTOM_UPDATE=true zsh -i -c exit; then
  echo $(success "First run successful!")
else
  fail "First run failed"
  exit 1
fi

echo $(success "All done!")
