ZDS=$0 debug Ensuring brew is installed
if ! [ -e /home/linuxbrew/.linuxbrew/bin/brew ]; then 
  echo $(warn Brew not installed)
  # Official installation type
  sudo apt install build-essential
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if ! command -v brew &> /dev/null; then
  zds=$0 debug Setting up brew shell integration
  local BREW_BIN_PATH="/home/linuxbrew/.linuxbrew/bin"
  export PATH="$PATH:$BREW_BIN_PATH"
  eval "$($BREW_BIN_PATH/brew shellenv zsh)"
fi

