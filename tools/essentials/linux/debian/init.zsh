ZDS=$0 debug Loading Debian Linux essentials

if [[ "$ZSH_ARCH" == aarch64 || "$ZSH_ARCH" == arm64 ]]; then
  ZDS=$0 debug Using apt for ARM64 Debian Linux
else
  import tools.essentials.linux.debian.brew
fi
