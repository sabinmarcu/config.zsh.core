# Copilot Instructions

## Repository Summary

This is a modular Zsh configuration repository. The runtime entrypoint is [init.zsh](../init.zsh), intended to be symlinked to `~/.zshrc`.

Additional context:

- [../docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md)
- [../docs/OPERATIONS.md](../docs/OPERATIONS.md)
- [../docs/AGENT-PLAYBOOK.md](../docs/AGENT-PLAYBOOK.md)

## Implementation Expectations

- Preserve load order in [init.zsh](../init.zsh).
- Prefer module-based changes via `import` paths.
- Keep setup/provisioning logic update-gated with `shouldUpdate`.
- Keep startup fast for normal interactive shells.

## File Placement

- Core internals: [core](../core)
- Shell config defaults and hooks: [config](../config)
- Tool/plugin setup: [tools](../tools)
- Registries: [presets](../presets)
- User commands: [user](../user)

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
