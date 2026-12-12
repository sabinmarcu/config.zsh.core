local ds=$(debugScope $0)

function _brew_install {
  ZDS="$ds:brew" debug Installing "$@"
  brew install $@ 
}
_cleanup _brew_install

function _yay_install {
  ZDS="$ds:yay" debug Installing "$@"
  yes | yay -S $@
}
_cleanup _yay_install

function _apt_install {
  if command -v apt-get &> /dev/null; then
    ZDS="$ds:apt-get" debug Installing "$@"
    sudo apt-get install "$@"
  else
    ZDS="$ds:apt" debug Installing "$@"
    sudo apt install "$@"
  fi
}
_cleanup _apt_install

function _apk_install {
  ZDS="$ds:apk" debug Installing "$@"
  apk add --no-cache $@
}
_cleanup _apk_install

function _rpm_ostree_install {
  ZDS="$ds:rpm-ostree" debug Installing "$@"
  rpm-ostree install $@
}

function _linux_install {
  if command -v apk &> /dev/null; then
    _apk_install $@
    return 0
  fi
  if [[ "$ZSH_ARCH" == aarch64 || "$ZSH_ARCH" == arm64 ]] &&
      { command -v apt-get &> /dev/null || command -v apt &> /dev/null; }; then
    _apt_install "$@"
    return $?
  fi
  if command -v brew &> /dev/null; then
    _brew_install $@
    return 0
  fi
  if command -v rpm-ostree &> /dev/null; then
    _rpm_ostree_install $@
    return 0
  fi
  if command -v apt-get &> /dev/null || command -v apt &> /dev/null; then
    _apt_install "$@"
    return $?
  fi
  if command -v yay &> /dev/null; then
    _yay_install $@
    return 0
  fi
  echo  $(error "Don't know what to install this with (even if I know you're on linux)")
}
_cleanup _linux_install

function omninstall {
  ZDS=$ds debug Installing "$@"
  case $ZSH_PLATFORM in
    macos*) _brew_install $@;;
    alpine*) _apk_install $@;;
    linux*) _linux_install "$@";;
    *) echo $(error "Don't know what to install this with!");;
  esac
}
_cleanup omninstall
