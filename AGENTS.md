# AGENTS

Guidance for AI coding agents working in this repository.

## Scope

This repository is a modular Zsh configuration system. The user entrypoint is [init.zsh](init.zsh), usually symlinked to `~/.zshrc`.

This repository is the core/shared repo after split. It should stay reusable across machines and users.

See also:

- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- [docs/AGENT-PLAYBOOK.md](docs/AGENT-PLAYBOOK.md)
- [CONTRIBUTING.md](CONTRIBUTING.md)
- [CHANGELOG.md](CHANGELOG.md)

## Architecture Contract

- Keep startup orchestrated from [init.zsh](init.zsh).
- Keep core mechanisms in [core](core) and avoid leaking internals into user modules.
- Use `import` module paths (dot notation) instead of ad hoc `source` when integrating new modules.
- Respect the existing load order: pre -> local pre -> tools -> config -> local post -> run plugins/tools -> post -> user -> cleanup.
- Preserve overlay compatibility through `ZSH_EXTERNAL_PRE_BOOTSTRAP`, `ZSH_EXTERNAL_ROOT`, `ZSH_EXTERNAL_PATHS`, and `ZSH_MODULE_ROOTS`.

## Where Changes Belong

- Framework internals:
  - [core/bootstrap/import.zsh](core/bootstrap/import.zsh)
  - [core/bootstrap/cleanup.zsh](core/bootstrap/cleanup.zsh)
  - [core/bootstrap/debug.zsh](core/bootstrap/debug.zsh)
- Shared defaults:
  - [config/defaults](config/defaults)
  - [config/alias.zsh](config/alias.zsh)
- Tool and plugin orchestration:
  - [tools/essentials/init.zsh](tools/essentials/init.zsh)
  - [tools/antidote.zsh](tools/antidote.zsh)
  - [presets/tools.zsh](presets/tools.zsh)
  - [presets/plugins.zsh](presets/plugins.zsh)
  - [presets/sesh.zsh](presets/sesh.zsh)
  - [presets/yazi.zsh](presets/yazi.zsh)
- Reserved overlay hook:
  - [user/init.zsh](user/init.zsh) (keep minimal; do not add personal workflows here)

Overlay note:

- Core keeps shared baseline presets.
- Personal overlays may provide same-path preset modules for intentional override or replacement.

## Coding Rules for This Repo

- Keep changes minimal and local.
- Preserve shell compatibility with existing style (Zsh scripts, no unnecessary framework rewrites).
- Prefer adding small module files and importing them, rather than bloating existing files.
- Avoid introducing heavy runtime cost in startup path.
- Put machine-specific/private behavior into local config loaders, not committed defaults.
- Do not commit personal workflow scripts or machine-only command modules to this repo.

## Lifecycle and Cleanup

Bootstrap helpers are registered for cleanup through `_cleanup` and removed by `_runCleanup` in non-debug mode.

- If you add temporary bootstrap-only helpers in core/bootstrap or similar startup-only modules, register them with `_cleanup`.
- Do not cleanup user-facing commands meant to persist for interactive use.

## Update-Gated Operations

Provisioning logic is gated by `shouldUpdate` from [core/utils/update.zsh](core/utils/update.zsh).

- Expensive operations (install/update/compile) should run only under update mode when possible.
- Runtime shell startup should remain fast when update mode is not enabled.

## Validation Checklist for Agents

After edits:

1. Syntax check changed files:

```zsh
zsh -n path/to/file.zsh
```

2. If many files changed, run:

```zsh
rg --files -g '*.zsh' | while read -r f; do zsh -n "$f" || echo "SYNTAX_ERROR $f"; done
```

3. If behavior depends on update mode, test both:

```zsh
zsh -i -c exit
ZSH_CUSTOM_UPDATE=true zsh -i -c exit
```

## AI Release Flow

For any code-change task, follow this two-commit flow:

1. Commit code changes first.
2. Update [CHANGELOG.md](CHANGELOG.md) with a section keyed by the code commit hash.
3. Commit the changelog update as a separate commit.

Commit format requirements:

- Use Conventional Commits.
- Specify a scope when possible.
- Preferred examples: `fix(zsh): ...`, `docs(changelog): ...`, `chore(release): ...`.

## Agent Notes

- Prefer fixing root causes, not masking failures.
- Do not reorder global startup phases unless explicitly requested.
- If adding a new tool/plugin preset, wire it through existing registries instead of hard-coding.
- Keep core standalone-bootable even when no external overlay repo is configured.
