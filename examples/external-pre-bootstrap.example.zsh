#!/usr/bin/env zsh

# Full ~/.zshrc example for splitting core and personal repos.
# Copy this file to ~/.zshrc and adjust paths as needed.

# Core repo root.
export ZSH_CORE_HOME="${HOME}/.config/zsh"

# Personal overlay repo root (loaded before ZSH_CUSTOM fallback).
export ZSH_EXTERNAL_ROOT="${HOME}/.config/zsh_custom"

# Optional extra overlay roots (colon-separated).
# export ZSH_EXTERNAL_PATHS="${HOME}/.config/zsh_team:${HOME}/.config/zsh_machine"

# Optional explicit import root order (highest precedence first).
# When set, this overrides ZSH_EXTERNAL_ROOT/ZSH_EXTERNAL_PATHS fallback logic.
# export ZSH_MODULE_ROOTS="${ZSH_EXTERNAL_ROOT}:${ZSH_CORE_HOME}"

# Optional pre-bootstrap hook file for host/team-specific setup.
# This file may set or override the root variables above.
export ZSH_EXTERNAL_PRE_BOOTSTRAP="${HOME}/.config/zsh_custom/pre-bootstrap.zsh"

# Start core config.
source "${ZSH_CORE_HOME}/init.zsh"
