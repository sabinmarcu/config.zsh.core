local unameOut="$(uname -s)"
local machine
case "${unameOut}" in
    Alpine*)    machine=linux;;
    Linux*)     machine=linux;;
    Darwin*)    machine=macos;;
    CYGWIN*)    machine=cygwin;;
    MINGW*)     machine=mingw;;
    *)          machine="UNKNOWN:${unameOut}"
esac
export ZSH_PLATFORM=${machine}
export ZSH_ARCH=$(uname -m)
