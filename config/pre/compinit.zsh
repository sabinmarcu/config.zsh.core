local grok_bin="$HOME/.grok/bin"
local grok_completions="$HOME/.grok/completions/zsh"

if [[ -d "$grok_bin" ]]; then
  _prependPath "$grok_bin"
fi

if [[ -d "$grok_completions" ]]; then
  fpath=("$grok_completions" $fpath)
fi

ensureCompinit
