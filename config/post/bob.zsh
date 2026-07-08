local BOB_DEFAULT_VERSION=${BOB_DEFAULT_VERSION_NEOVIM:-${PBOB_DEFAULT_VERSION_NEOVIM:-stable}}
local BOB_NVIM_BIN="${BOB_NVIM_BIN:-$HOME/.local/share/bob/nvim-bin}"

if command -v bob &> /dev/null && $(shouldUpdate); then
  ZDS=$0 debug "Installing neovim via bob"
  bob install "$BOB_DEFAULT_VERSION"
  bob use "$BOB_DEFAULT_VERSION"
fi

_updatePath "$BOB_NVIM_BIN"