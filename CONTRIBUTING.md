# Contributing

Thanks for contributing to this Zsh configuration.

## Scope

This repository is a modular shell configuration system. The main runtime entrypoint is [init.zsh](init.zsh), usually linked to ~/.zshrc.

## Before You Change Anything

1. Read architecture and operations docs:
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- [docs/OPERATIONS.md](docs/OPERATIONS.md)

2. Keep edits small and scoped.

3. Preserve startup phase order unless change explicitly requires it.

## Where To Put Changes

- Core loading/debug/cleanup internals: [core/bootstrap](core/bootstrap)
- Shared constants and utils: [core/constants](core/constants), [core/utils](core/utils)
- Shared shell defaults and aliases: [config/defaults](config/defaults), [config/alias.zsh](config/alias.zsh)
- Tooling and plugin orchestration: [tools](tools)
- Tool/plugin registries: [presets](presets)
- Personal workflow functions: [user](user)

## Preferred Patterns

- Prefer adding small module files over expanding large scripts.
- Prefer import-based wiring over ad hoc source calls.
- Gate expensive install/update work behind update mode where possible.
- Keep machine-specific or private overrides out of committed shared defaults.

## Validation

Run syntax checks on changed files:

```zsh
zsh -n path/to/changed-file.zsh
```

Run broad syntax checks when touching many files:

```zsh
rg --files -g '*.zsh' | while read -r f; do zsh -n "$f" || echo "SYNTAX_ERROR $f"; done
```

Smoke-test startup behavior:

```zsh
zsh -i -c exit
ZSH_CUSTOM_UPDATE=true zsh -i -c exit
```

## Documentation

If behavior changes, update docs in the same change set:

- User-visible behavior: [README.md](README.md)
- Operational behavior: [docs/OPERATIONS.md](docs/OPERATIONS.md)
- Architecture or module boundaries: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- Agent expectations: [AGENTS.md](AGENTS.md), [docs/AGENT-PLAYBOOK.md](docs/AGENT-PLAYBOOK.md)

## Commit And Changelog Policy

- Use Conventional Commits for all commits.
- Include scope when possible.
- Changelog is commit-hash based, not release-version based.

For code changes:

1. Commit code changes first.
2. Update [CHANGELOG.md](CHANGELOG.md) with the hash of that code commit.
3. Commit the changelog update separately.

## Pull Request Checklist

- Change is scoped and reversible.
- Validation commands were run.
- Docs updated if needed.
- No secrets or host-specific private data committed.
