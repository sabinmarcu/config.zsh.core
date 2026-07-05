# Copilot Instructions

## Repository Summary

This is a modular Zsh configuration repository. The runtime entrypoint is [init.zsh](../init.zsh), intended to be symlinked to `~/.zshrc`.

This repository is the core/shared layer in a split setup. Personal and machine-specific workflows should live in an external overlay repo.

Additional context:

- [../docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md)
- [../docs/OPERATIONS.md](../docs/OPERATIONS.md)
- [../docs/AGENT-PLAYBOOK.md](../docs/AGENT-PLAYBOOK.md)

## Implementation Expectations

- Preserve load order in [init.zsh](../init.zsh).
- Prefer module-based changes via `import` paths.
- Keep setup/provisioning logic update-gated with `shouldUpdate`.
- Keep startup fast for normal interactive shells.
- Preserve overlay compatibility (`ZSH_EXTERNAL_PRE_BOOTSTRAP`, `ZSH_EXTERNAL_ROOT`, `ZSH_EXTERNAL_PATHS`, `ZSH_MODULE_ROOTS`).

## File Placement

- Core internals: [core](../core)
- Shell config defaults and hooks: [config](../config)
- Tool/plugin setup: [tools](../tools)
- Shared registries/default presets: [presets](../presets)
- Reserved overlay hook module: [user/init.zsh](../user/init.zsh) (do not add personal command files)

Split policy:

- Keep baseline preset definitions in core.
- Put personal/machine-specific preset changes in the personal overlay repo.

## Validation

Run syntax checks on edited scripts:

```zsh
zsh -n <changed-file>.zsh
```

For broad checks:

```zsh
rg --files -g '*.zsh' | while read -r f; do zsh -n "$f" || echo "SYNTAX_ERROR $f"; done
```

## Style

- Keep scripts concise and composable.
- Avoid unnecessary refactors.
- Add comments only when logic is non-obvious.
