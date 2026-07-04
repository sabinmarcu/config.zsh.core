# Operations

Operational guide for maintaining and debugging this Zsh configuration in day-to-day use.

## Install and Relink

Fresh install:

```zsh
zsh install.zsh
```

Relink entrypoint and run first update:

```zsh
zsh configure.zsh
```

Manual link flow:

```zsh
mv ~/.zshrc ~/.zshrc.old 2>/dev/null
ln -s ~/.config/zsh/init.zsh ~/.zshrc
ZSH_CUSTOM_UPDATE=true zsh
```

## Startup Modes

Normal interactive startup:

```zsh
zsh
```

Update/provisioning startup:

```zsh
ZSH_CUSTOM_UPDATE=true zsh
```

Use update mode when:

- You changed [presets/plugins.zsh](../presets/plugins.zsh)
- You changed [presets/tools.zsh](../presets/tools.zsh)
- You need missing tools auto-installed

## Debugging

Enable full debug:

```zsh
ZSH_DEBUG=true zsh
```

Filter by scope prefix:

```zsh
ZSH_DEBUG='tools:' zsh
```

Useful scope families:

- `core:*`
- `tools:*`
- `config:*`
- `user:*`

## Validation and Health Checks

Validate all shell scripts:

```zsh
rg --files -g '*.zsh' | while read -r f; do zsh -n "$f" || echo "SYNTAX_ERROR $f"; done
```

Quick startup sanity checks:

```zsh
zsh -i -c 'echo shell-ok'
ZSH_CUSTOM_UPDATE=true zsh -i -c 'echo update-ok'
```

## Common Tasks

### Add a new CLI tool

1. Edit [presets/tools.zsh](../presets/tools.zsh)
2. Add optional config file in [tools/essentials/config](../tools/essentials/config)
3. Run update mode

### Add a new plugin

1. Edit [presets/plugins.zsh](../presets/plugins.zsh)
2. Run update mode

### Add local machine secrets/paths

Use local overlays instead of committing secrets:

- `~/.zshrc.local`
- `~/.pre.zshrc.local`
- `~/.post.zshrc.local`

## Troubleshooting

### Plugins did not update

- Ensure you ran with `ZSH_CUSTOM_UPDATE=true`.
- Confirm [tools/antidote.zsh](../tools/antidote.zsh) can access Antidote.
- Remove stale plugin artifacts and rerun update:

```zsh
rm -f ~/.zsh_plugins.zsh ~/.zsh_plugins.txt
ZSH_CUSTOM_UPDATE=true zsh
```

### A tool is still missing after update

- Verify tool entry in [presets/tools.zsh](../presets/tools.zsh)
- Verify package manager availability for your OS
- Run update with debug:

```zsh
ZSH_DEBUG='tools:' ZSH_CUSTOM_UPDATE=true zsh
```

### Startup is slow

- Run with scoped debug and identify costly modules.
- Move expensive one-time operations behind update mode.
- Prefer late user scripts for interactive-only workflows.

### Local overrides not applying

- Confirm file naming matches expected loader patterns.
- Add debug and inspect loader messages from [config/local/loadLocalConfig.zsh](../config/local/loadLocalConfig.zsh).

## Maintenance Guidance

- Keep modules small and single-purpose.
- Preserve existing startup phase order.
- Avoid adding network calls to normal startup path.
- Favor registry changes over ad hoc runtime logic.
