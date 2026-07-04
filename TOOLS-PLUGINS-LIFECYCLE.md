# Tools And Plugins Lifecycle

This guide explains where tools, plugins, and local pre/post files fit into startup.

## Startup Order (Relevant Parts)

1. Core bootstrap loads.
2. `plugins=()` and `tools=()` are initialized.
3. Pre hooks run, including local pre files.
4. Plugin setup runs.
5. Tool setup runs.
6. Post hooks run, including local post files.

Local pre files are the right place for custom tool/plugin arrays.

## Local Files

Loaded from the home directory:

- `.zshrc.local`
- `.pre.zshrc.local` and `.pre.zshrc.*.local`
- `.post.zshrc.local` and `.post.zshrc.*.local`

## Tools Array Format

Define `tools` as an associative array in local pre:

```zsh
typeset -gA tools
tools=(
  rg ripgrep
  fd fd
  bat bat
  jq jq
  atuin atuin
)
```

Format is `command package`.

## Plugins Array Format

Define `plugins` as an indexed array in local pre:

```zsh
typeset -ga plugins
plugins=(
  'willghatch/zsh-saneopt'
  'zsh-users/zsh-autosuggestions'
  'zsh-users/zsh-syntax-highlighting'
  'romkatv/powerlevel10k'
  'atuinsh/atuin'
)
```

Each item is an antidote plugin spec.

## Optional Runtime Defaults

Set runtime defaults in `~/.zshrc` before sourcing init:

```zsh
export PROTO_DEFAULT_VERSION_NODE='lts'
export PROTO_DEFAULT_VERSION_YARN='latest'
export PROTO_DEFAULT_VERSION_NEOVIM='stable'
```

These are applied during update mode.
