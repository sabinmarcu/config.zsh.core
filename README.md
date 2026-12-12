# config.zsh

A modular Zsh configuration framework with a clear load pipeline, OS-aware tooling setup, plugin management via Antidote, and user/local override layers.

The intended entrypoint is [init.zsh](init.zsh), symlinked to `~/.zshrc`.

## What This Repo Does

- Boots Zsh from a single entrypoint with predictable module loading.
- Separates core framework, defaults, tool/plugin orchestration, and user custom functions.
- Supports first-run/update provisioning using `ZSH_CUSTOM_UPDATE=true`.
- Supports host-local overrides using `~/.zshrc.local` and prefixed variants.
- Supports external module overlays through environment-configured module roots.

## Documentation Index

- User guide: [README.md](README.md)
- Architecture deep dive: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- Operations and troubleshooting: [docs/OPERATIONS.md](docs/OPERATIONS.md)
- Agent guidance: [AGENTS.md](AGENTS.md)
- Agent implementation playbook: [docs/AGENT-PLAYBOOK.md](docs/AGENT-PLAYBOOK.md)
- Contributing guide: [CONTRIBUTING.md](CONTRIBUTING.md)
- Changelog: [CHANGELOG.md](CHANGELOG.md)

## Quick Start

For most users, use the fully commented base example and keep setup minimal:

1. Copy [examples/basic-tools-presets.example.zsh](examples/basic-tools-presets.example.zsh) to `~/.zshrc`.
2. Use [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for lifecycle-aware tools/plugins customization.
3. Run first-time provisioning:

```zsh
ZSH_CUSTOM_UPDATE=true zsh
```

Alternative install paths:

- Fresh install from repo root: [install.zsh](install.zsh)
- Relink/reconfigure existing clone: [configure.zsh](configure.zsh)

Both entrypoints are configurable at runtime:

- `ZSH_INSTALL_PATH` overrides the clone destination, defaulting to `~/.config/zsh_core`
- `ZSH_REPO_URL` overrides the repository clone URL, defaulting to `https://github.com/sabinmarcu/config.zsh.core.git`
- `ZSH_RC` overrides the `~/.zshrc` target path

Bootstrap from curl if you do not want to clone first:

```zsh
curl -fsSL https://raw.githubusercontent.com/sabinmarcu/config.zsh.core/main/install.zsh | zsh
```

## Linux Package Managers

- ARM64 Debian systems (`aarch64` or `arm64`), including 64-bit Raspberry Pi OS, skip Linuxbrew setup and install tools with `apt-get`, falling back to `apt`. Apt takes precedence even when Brew is already on `PATH`.
- Other Debian systems retain Linuxbrew/Homebrew. Missing Linuxbrew is provisioned only with `ZSH_CUSTOM_UPDATE=true`; existing installations remain available during normal startup.
- Debian detection accepts either `apt-get` or `apt`. Package installation uses `sudo` and may prompt for authorization or confirmation.
- Tool preset package names are passed to the selected installer unchanged; use Debian package names on apt systems (for example, `fd-find` rather than Homebrew's `fd`).

## Startup Flow

The runtime load order is defined in [init.zsh](init.zsh):

1. Set `ZSH_CUSTOM` to repo path.
2. Optionally source `ZSH_EXTERNAL_PRE_BOOTSTRAP` when provided.
3. Load core bootstrap via [core/init.zsh](core/init.zsh).
4. Initialize `plugins=()` and `tools=()` registries.
5. Import `config.pre.*` hooks.
6. Import `config.local.pre` local pre-hooks.
7. Import [tools/init.zsh](tools/init.zsh).
8. Import [config/init.zsh](config/init.zsh).
9. Import `config.local.post` local post-hooks.
10. Run `_runPlugins` (plugin bundle compile/load).
11. Run `_runTools` (ensure/install/configure tools).
12. Import `config.post.*` hooks.
13. Import `user.*` scripts.
14. Cleanup temporary bootstrap functions and symbols.

## External Overlays

Module imports can resolve from multiple roots in this order:

1. `ZSH_MODULE_ROOTS` (colon-separated, explicit override)
2. Otherwise: `ZSH_EXTERNAL_ROOT`, then `ZSH_EXTERNAL_PATHS` (colon-separated), then `ZSH_CUSTOM`

This allows running a core repo with personal overlays in a separate repo while preserving the same import paths.

### Quick Start

Use [examples/external-pre-bootstrap.example.zsh](examples/external-pre-bootstrap.example.zsh) for the full, commented `~/.zshrc` overlay setup.

Minimal root-aware setup:

```zsh
export ZSH_EXTERNAL_PRE_BOOTSTRAP="$HOME/.config/zsh_custom/pre-bootstrap.zsh"
source "$HOME/.config/zsh/init.zsh"
```

For editor workflow, keep a multi-root workspace file outside this repo, for example at `~/Projects/zsh-core-personal.code-workspace`.

## Repository Layout

- [init.zsh](init.zsh): Main entrypoint.
- [core](core): Framework internals.
- [config](config): Shell defaults, aliases, prompt, pre/post hooks.
- [tools](tools): Tool and plugin orchestration.
- [presets](presets): Tool/plugin registries and grouped presets.
- [user](user): Personal user commands/functions/aliases.

### Core Responsibilities

- [core/bootstrap/import.zsh](core/bootstrap/import.zsh): `import` and wildcard module resolution.
- [core/bootstrap/debug.zsh](core/bootstrap/debug.zsh): scoped debug logging.
- [core/bootstrap/cleanup.zsh](core/bootstrap/cleanup.zsh): unload helper funcs/symbols after init.
- [core/constants](core/constants): env/platform/style constants.
- [core/utils](core/utils): style, compinit, install/update/path helpers.

### Tooling Responsibilities

- [tools/antidote.zsh](tools/antidote.zsh): plugin manager setup and plugin bundle generation.
- [tools/essentials/init.zsh](tools/essentials/init.zsh): tools ensure/install/config loop.
- [tools/essentials/linux](tools/essentials/linux) and [tools/essentials/macos](tools/essentials/macos): OS bootstrap.
- [tools/essentials/config](tools/essentials/config): per-tool shell config snippets.

## Customization

### 1) Local machine overrides (recommended)

Loaded by [config/local/loadLocalConfig.zsh](config/local/loadLocalConfig.zsh):

- `~/.zshrc.local`
- `~/.pre.zshrc.local`, and matching `.pre.zshrc*.local`
- `~/.post.zshrc.local`, and matching `.post.zshrc*.local`

Use this for host-specific tokens, paths, and private aliases.

### 2) Plugin list

Edit [presets/plugins.zsh](presets/plugins.zsh). The list is consumed by [tools/antidote.zsh](tools/antidote.zsh).

### 3) Tool list

Edit [presets/tools.zsh](presets/tools.zsh). Runtime checks and installs are handled by [tools/essentials/init.zsh](tools/essentials/init.zsh).

### 4) Personal commands

Add scripts under [user](user). They load late via `import "user.*"`.

## Update and Provisioning Modes

`shouldUpdate` is defined in [core/utils/update.zsh](core/utils/update.zsh).

When `ZSH_CUSTOM_UPDATE=true`:

- Plugin bundle sources are regenerated and compiled.
- Missing tools from presets are installed through `omninstall`.

Run manually:

```zsh
ZSH_CUSTOM_UPDATE=true zsh
```

## Debugging

Enable all debug logs:

```zsh
ZSH_DEBUG=true zsh
```

Scope debug to a prefix (example):

```zsh
ZSH_DEBUG='tools:' zsh
```

## Validation

Syntax-check all Zsh files:

```zsh
rg --files -g '*.zsh' | while read -r f; do zsh -n "$f" || echo "SYNTAX_ERROR $f"; done
```

## Notes

- Most bootstrap helper functions are removed after startup by cleanup logic.
- Keep modules small and import-driven.
- Prefer adding machine-specific behavior in local files instead of committing it into shared defaults.
