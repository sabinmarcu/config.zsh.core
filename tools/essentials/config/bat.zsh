local batBin=$(command -v bat || command -v batcat)
if [ -z "$batBin" ]; then
  return 0
fi

if isAgentShell; then
  export PAGER=cat
  export MANPAGER=cat
  return 0
fi

# Keep the real `cat` reachable once `cat` is shadowed.
alias rcat="$(command -v cat)"
alias cat="$batBin"

export PAGER="$batBin"
export MANPAGER="sh -c 'col -bx | $batBin -l man -p'"
export MANROFFOPT="-c"
