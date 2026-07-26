local ds=$(debugScope $0)

function errorPath {
  ZDS=$ds ZSH_DEBUG=true debug "'\033[0;31m$1\033[0m'\033[0;33m ${@:2}\033[0m"
}
_cleanup errorPath

function zsh_resolve {
  if [ -f $1 ]; then
    echo $1
  elif [ -f $1.zsh ]; then
    echo $1.zsh
  elif [ -f $1/init.zsh ]; then
    echo $1/init.zsh 
  elif [ -d $1 ]; then
    local -a matches
    matches=($1/*.zsh(N) $1/init.zsh(N))
    if [ ${#matches} -eq 0 ]; then
      return 1
    fi
    for file in $matches; do
      echo $file
    done
  elif toExpand=$(echo "$1" | grep "\*$"); then
    local -a matches
    matches=(${~toExpand}(N))
    if [ ${#matches} -eq 0 ]; then
      return 1
    fi
    for file in $matches; do
      echo $file
    done
  else
    return 1
  fi
  return 0
}
_cleanup zsh_resolve

declare -A cache
function zsh_import_one {
  if importPath=$(zsh_resolve "$1"); then
    if ! (($+cache[$importPath])); then
      ZDS=$ds debug importing $importPath
      cache[$importPath]=true
      source $importPath
    fi
  else
    errorPath $1 "isn't a valid file"
    return 1
  fi
  return 0
}
_cleanup zsh_import_one

function zsh_import {
  ZDS=$ds debug importing all $@
  local toImport=($@)
  for importPath in $toImport; do
    ZDS=$ds debug importing one $importPath
    zsh_import_one $importPath
  done
}
_cleanup zsh_import

function _cleanupImportCache {
  cache=()
}
_cleanup _cleanupImportCache

function module_roots {
  local -a requestedRoots uniqueRoots

  if [ ! -z "$ZSH_MODULE_ROOTS" ]; then
    requestedRoots=("${(@s/:/)ZSH_MODULE_ROOTS}")
  else
    if [ ! -z "$ZSH_EXTERNAL_ROOT" ]; then
      requestedRoots+=("$ZSH_EXTERNAL_ROOT")
    fi
    if [ ! -z "$ZSH_EXTERNAL_PATHS" ]; then
      requestedRoots+=("${(@s/:/)ZSH_EXTERNAL_PATHS}")
    fi
    requestedRoots+=("$ZSH_CUSTOM")
  fi

  for root in $requestedRoots; do
    if [ -n "$root" ] && ! (($uniqueRoots[(Ie)$root])); then
      uniqueRoots+=("$root")
    fi
  done

  if [ ${#uniqueRoots} -eq 0 ]; then
    uniqueRoots+=("$ZSH_CUSTOM")
  fi

  echo "${(F)uniqueRoots}"
}
_cleanup module_roots

function resolve {
  local request=$(echo $1 | sed 's/\./\//g')
  local -a roots resolutions

  roots=("${(@f)$(module_roots)}")
  for root in $roots; do
    local import="$root/$request"
    if resolution=$(zsh_resolve "$import"); then
      resolutions+=("${(@f)resolution}")
    fi
  done

  if [ ${#resolutions} -gt 0 ]; then
    echo "${(F)resolutions}"
    return 0
  fi

  return 1
}
_cleanup resolve

function import {
  if resolution=$(resolve $1); then
    zsh_import $(echo $resolution | tr "\n" " ")
    return 0
  else
    errorPath $1 "is not a valid module"
    return 1
  fi
}
_cleanup import

