#!/usr/bin/env zsh

set -euo pipefail

local SOURCE_PATH=${(%):-%N} || $0
local SCRIPT_PATH=$(cd -- "$(dirname -- "$(readlink -f "${SOURCE_PATH}" || ${SOURCE_PATH})" )" &> /dev/null && pwd)

local ZSH_REPO_ROOT="${ZSH_REPO_ROOT:-$SCRIPT_PATH}"
local ZSH_RC="${ZSH_RC:-$HOME/.zshrc}"
local BASIC_EXAMPLE="${BASIC_EXAMPLE:-$ZSH_REPO_ROOT/examples/basic-tools-presets.example.zsh}"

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
    local mv_cmd="${commands[mv]:-/bin/mv}"
    "$mv_cmd" "$path" "$backup"
  fi
}

function confirm_replace() {
  local path="$1"
  if ! [ -e "$path" ] && ! [ -L "$path" ]; then
    return 0
  fi

  local reply
  printf '%s [y/N] ' "$(warn "$path exists. Back it up and replace it?")"
  read -r reply
  case "$reply" in
    y|Y|yes|YES|Yes)
      backup_path "$path"
      return 0
      ;;
    *)
      fail "Aborting without changing $path"
      return 1
      ;;
  esac
}

if ! [ -r "$BASIC_EXAMPLE" ]; then
  fail "Missing example file at $BASIC_EXAMPLE"
  exit 1
fi

if ! [ -d "$ZSH_REPO_ROOT" ]; then
  fail "Missing installed core repository at $ZSH_REPO_ROOT"
  exit 1
fi

if [ -e "$ZSH_RC" ] && [ "$ZSH_RC" -ef "$ZSH_REPO_ROOT/init.zsh" ]; then
  echo $(success "Config already linked")
  exit 0
fi

confirm_replace "$ZSH_RC" || exit 1

{
  while IFS= read -r line; do
    if [ -z "$line" ] || [[ "$line" == \#* ]]; then
      print -r -- "$line"
    else
      print -r -- "# $line"
    fi
  done < "$BASIC_EXAMPLE"
  print -r -- ""
  print -r -- "source \"$ZSH_REPO_ROOT/init.zsh\""
} > "$ZSH_RC"

echo $(success "Wrote $ZSH_RC")

echo $(info "Running first update")
if ZSH_CUSTOM_UPDATE=true zsh -i -c exit; then
  echo $(success "First update successful!")
else
  fail "First update failed"
  exit 1
fi