# Proto Config
export PROTO_HOME="$HOME/.proto";
export PROTO_AUTO_INSTALL=true
local PROTO_NEOVIM_PLUGIN_URL="https://raw.githubusercontent.com/yuhua99/proto-toml-plugins/refs/heads/main/neovim/neovim.toml"

# Install Proto if it doesn't exist
if ! command -v proto &> /dev/null; then
  ZDS=$0 debug "Proto not found. Installing"
  if command -v curl &> /dev/null; then
    bash <(curl -fsSL https://moonrepo.dev/install/proto.sh) --yes --no-profile
  else
    echo $(warn "Proto install requires curl, but curl was not found")
  fi
fi

if command -v proto &> /dev/null; then
  _prependPath "$PROTO_HOME/shims"
  _prependPath "$PROTO_HOME/bin"

  export __ORIG_PATH="$PATH"

  _proto_activate_hook() {
    trap '' SIGINT
    output=$(proto activate zsh --export)
    if [ -n "$output" ]; then
      eval "$output";
    fi
    trap - SIGINT
  }

  typeset -ag chpwd_functions
  if (( ! ${chpwd_functions[(I)_proto_activate_hook]} )); then
    chpwd_functions=(_proto_activate_hook $chpwd_functions)
  fi

  _proto_activate_hook

  # Install some defaults
  if $(shouldUpdate); then
    local DEFAULT_NODE_VERSION=${PROTO_DEFAULT_VERSION_NODE:-${PPROTO_DEFAULT_VERSION_NODE:-latest}}
    local DEFAULT_YARN_VERSION=${PROTO_DEFAULT_VERSION_YARN:-${PPROTO_DEFAULT_VERSION_YARN:-latest}}
    local DEFAULT_NEOVIM_VERSION=${PROTO_DEFAULT_VERSION_NEOVIM:-${PPROTO_DEFAULT_VERSION_NEOVIM:-latest}}

    ZDS=$0 debug "Ensuring neovim plugin is available"
    proto plugin add neovim "$PROTO_NEOVIM_PLUGIN_URL" &> /dev/null || true

    ZDS=$0 debug Installing nodejs
    proto install node ${DEFAULT_NODE_VERSION}

    ZDS=$0 debug Installing yarn
    proto install yarn ${DEFAULT_YARN_VERSION}

    ZDS=$0 debug Installing neovim
    proto install neovim ${DEFAULT_NEOVIM_VERSION}

    ZDS=$0 debug Setting up proto
    proto setup
  fi
fi

# Go paths
if ! [ -z $GOBIN ]; then
  _updatePath "$GOBIN"
  _updatePath "$GOBIN/bin"
  _updatePath "$HOME/go/bin"
fi

if ! [ -z $GOPATH ]; then
  _updatePath "$GOPATH/bin"
fi

# Node paths
_prependPath "$HOME/.proto/tools/node/globals/bin"

# Python (experimental)
_updatePath "$HOME/.local/bin"

# Bun
_updatePath "$HOME/.bun/bin"

# Deno
if ! [ -z $DENO_INSTALL_ROOT ]; then
  _updatePath "$DENO_INSTALL_ROOT/bin"
fi
if ! [ -z $DENO_HOME ]; then
  _updatePath "$DENO_HOME/bin"
fi
_updatePath "$HOME/.deno/bin"
