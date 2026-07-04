#!/usr/bin/env zsh

local XDG_CUSTOM_HOME=${XDG_CUSTOM_HOME:-"$HOME/.config"}
export ZSH_CUSTOM=${ZSH_CUSTOM:-"$XDG_CUSTOM_HOME/zsh"}
local ZSH_RC="$HOME/.zshrc"
local ZSH_CUSTOM_REPO="sabinmarcu/config.zsh"
local ZSH_CUSTOM_REPO_SSH_URL="git@github.com:${ZSH_CUSTOM_REPO}.git"
local ZSH_CUSTOM_REPO_HTTPS_URL="https://github.com/${ZSH_CUSTOM_REPO}.git"
local ZSH_CUSTOM_REPO_ARCHIVE_BASE_URL="https://codeload.github.com/${ZSH_CUSTOM_REPO}/tar.gz/refs/heads"

function warn() {
  echo "\033[33m⚠ ${@}\033[0m"
}

function info() {
  echo "\033[34m ${@}\033[0m"
}

function success() {
  echo "\033[32m✓ ${@}\033[0m"
}

echo $(info Installing config)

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

function clone_repo() {
  if ! command -v git &> /dev/null; then
    return 1
  fi

  echo $(info "Installing with git (ssh)")
  if git clone "$ZSH_CUSTOM_REPO_SSH_URL" "$ZSH_CUSTOM"; then
    return 0
  fi

  echo $(warn "SSH clone failed. Trying HTTPS")
  git clone "$ZSH_CUSTOM_REPO_HTTPS_URL" "$ZSH_CUSTOM"
}

function fetch_archive() {
  local url="$1"
  local output="$2"
  if command -v curl &> /dev/null; then
    curl -fsSL "$url" -o "$output"
    return $?
  fi
  if command -v wget &> /dev/null; then
    wget -qO "$output" "$url"
    return $?
  fi
  return 1
}

function install_from_archive() {
  local tmpdir
  tmpdir=$(mktemp -d)
  local archive="$tmpdir/config.tar.gz"
  local branch
  local extracted

  for branch in main master; do
    local archive_url="${ZSH_CUSTOM_REPO_ARCHIVE_BASE_URL}/${branch}"
    echo $(info "Installing with archive ($branch)")
    if fetch_archive "$archive_url" "$archive"; then
      if command -v tar &> /dev/null; then
        tar -xzf "$archive" -C "$tmpdir" || continue
        extracted="$tmpdir/${ZSH_CUSTOM_REPO##*/}-${branch}"
        if [ -d "$extracted" ]; then
          mv "$extracted" "$ZSH_CUSTOM"
          rm -rf "$tmpdir"
          return 0
        fi
      fi
    fi
  done

  rm -rf "$tmpdir"
  return 1
}

function link_config() {
  local target="$ZSH_CUSTOM/init.zsh"
  if ! [ -f "$target" ]; then
    fail "Cannot link config: missing $target"
    return 1
  fi

  if [ -e "$ZSH_RC" ] && [ "$ZSH_RC" -ef "$target" ]; then
    echo $(success "Config already linked")
    return 0
  fi

  backup_path "$ZSH_RC"
  ln -s "$target" "$ZSH_RC"
  echo $(success Linked config)
}

function run_first_update() {
  echo $(info Starting first run)
  if ZSH_CUSTOM_UPDATE=true zsh -i -c exit; then
    echo $(success "First run successful!")
    return 0
  fi

  fail "First run failed"
  return 1
}

backup_path "$ZSH_CUSTOM"

if ! clone_repo; then
  if ! install_from_archive; then
    fail "Failed to install repository (git and archive methods failed)"
    exit 1
  fi
fi

echo $(success Installed config)
echo $(info Linking config)
link_config || exit 1
run_first_update || exit 1

echo $(success "All done!")
