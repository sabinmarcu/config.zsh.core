#!/usr/bin/env zsh

set -euo pipefail

local DEFAULT_INSTALL_PATH="$HOME/.config/zsh_core"
local ZSH_INSTALL_PATH="${ZSH_INSTALL_PATH:-$DEFAULT_INSTALL_PATH}"
local DEFAULT_REPO_URL="https://github.com/sabinmarcu/config.zsh.core.git"
local ZSH_REPO_URL="${ZSH_REPO_URL:-$DEFAULT_REPO_URL}"
local ZSH_CONFIG_SCRIPT="${ZSH_CONFIG_SCRIPT:-$ZSH_INSTALL_PATH/configure.zsh}"

function warn() {
  echo "\033[33m⚠ ${@}\033[0m"
}

function info() {
  echo "\033[34m ${@}\033[0m"
}

function success() {
  echo "\033[32m✓ ${@}\033[0m"
}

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

if [ -z "$ZSH_REPO_URL" ]; then
  fail "Cannot determine the core repository URL. Set ZSH_REPO_URL explicitly."
  exit 1
fi

if ! command -v git &> /dev/null; then
  fail "git is required to install the core repository"
  exit 1
fi

echo $(info "Installing core to $ZSH_INSTALL_PATH")
backup_path "$ZSH_INSTALL_PATH"

if ! git clone "$ZSH_REPO_URL" "$ZSH_INSTALL_PATH"; then
  fail "Failed to clone the core repository from $ZSH_REPO_URL"
  exit 1
fi

if ! [ -f "$ZSH_CONFIG_SCRIPT" ]; then
  fail "Missing configure script at $ZSH_CONFIG_SCRIPT"
  exit 1
fi

echo $(info "Running configure script")
exec zsh "$ZSH_CONFIG_SCRIPT"
