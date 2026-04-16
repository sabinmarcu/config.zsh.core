ZDS=$0 debug Ensuring brew is installed
if ! [ -e /home/linuxbrew/.linuxbrew/bin/brew ]; then 
  echo $(warn Brew not installed)
  # Official installation type
  sudo apt install build-essential
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if ! command -v brew &> /dev/null; then
  zds=$0 debug Setting up brew shell integration
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"
fi

