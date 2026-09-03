if ! [ -z $ZSH_CUSTOM_UPDATE ]; then
  echo "\033[2;34m Updating plugins and tools\033[0m"
else
#   if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#     source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
#   fi
fi

local SOURCE_PATH=${(%):-%N} || $0
local SCRIPT_PATH=$(cd -- "$(dirname -- "$(readlink -f "${SOURCE_PATH}" || ${SOURCE_PATH})" )" &> /dev/null && pwd)

# export ZSH_DEBUG=true
export ZSH_CUSTOM=$SCRIPT_PATH

# Optional hook for external/bootstrap configuration.
# Useful when running core from one repo and loading overlays from another.
if [ ! -z "$ZSH_EXTERNAL_PRE_BOOTSTRAP" ] && [ -r "$ZSH_EXTERNAL_PRE_BOOTSTRAP" ]; then
  source "$ZSH_EXTERNAL_PRE_BOOTSTRAP"
fi

source $ZSH_CUSTOM/core/init.zsh

plugins=()
tools=()

import "config.pre.*"

import config.local.pre
import tools
import config
import config.local.post

_runPlugins
_runTools

import "config.post.*"
import user

_applyAgentShellFixups

ZDS=$0 debug Final Path = `echo $PATH | tr -s ':' '\n'`

_cleanupImportCache
_runCleanup
