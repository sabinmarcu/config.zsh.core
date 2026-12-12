# Architecture

This document explains the runtime model, module boundaries, and extension points of this Zsh configuration.

## Runtime Model

The system has two modes:

- Normal interactive startup: fast path, minimal provisioning.
- Update/provisioning startup: enabled by `ZSH_CUSTOM_UPDATE=true`, allows install/compile actions.

Entrypoint: [init.zsh](../init.zsh)

## Load Graph

1. Entrypoint sets `ZSH_CUSTOM` and optionally sources `ZSH_EXTERNAL_PRE_BOOTSTRAP`.
2. Core loads bootstrap modules from [core/bootstrap](../core/bootstrap).
3. Entrypoint initializes registries:
   - `plugins=()`
   - `tools=()`
4. Pre hooks load from [config/pre](../config/pre) via wildcard import.
5. Local pre hooks load via [config/local/pre.zsh](../config/local/pre.zsh).
6. Tool subsystem is imported via [tools/init.zsh](../tools/init.zsh).
7. Main config is imported via [config/init.zsh](../config/init.zsh).
8. Local post-config hooks load via [config/local/post.zsh](../config/local/post.zsh).
9. Plugin runtime starts through `_runPlugins` from [tools/antidote.zsh](../tools/antidote.zsh).
10. Tool runtime starts through `_runTools` from [tools/essentials/init.zsh](../tools/essentials/init.zsh).
11. Post hooks load from [config/post](../config/post).
12. User scripts load from [user](../user).
13. Bootstrap cache and temp symbols are cleaned.

## Core Bootstrap Internals

### Import system

Implemented in [core/bootstrap/import.zsh](../core/bootstrap/import.zsh).

Features:

- Dot module resolution: `a.b.c -> <root>/a/b/c`.
- Supports multiple module roots via env vars:
  - `ZSH_MODULE_ROOTS` (colon-separated, explicit root order)
  - or fallback order: `ZSH_EXTERNAL_ROOT`, `ZSH_EXTERNAL_PATHS`, `ZSH_CUSTOM`
- File resolution fallback order:
  1. exact file
  2. `.zsh` suffix
  3. `init.zsh` in directory
  4. wildcard expansion
- In-process de-dup import cache.

Why it matters:

- Modules can be reorganized without changing callers, as long as import path resolves.
- Re-importing the same module in one startup does not double-source it.

### Cleanup lifecycle

Implemented in [core/bootstrap/cleanup.zsh](../core/bootstrap/cleanup.zsh).

- `_cleanup` registers temporary functions/symbols.
- `_runCleanup` removes them when debug mode is off.
- In debug mode, cleanup inventory is logged instead of removed.

Design intent:

- Keep startup helper namespace clean for interactive shell usage.

### Debug scope

Implemented in [core/bootstrap/debug.zsh](../core/bootstrap/debug.zsh).

- `ZSH_DEBUG=true` enables all debug logs.
- `ZSH_DEBUG=<prefix>` filters to matching scopes.
- Scope formatting normalizes paths into namespaced labels.

## Registry-Driven Subsystems

### Plugin registry

- Registry owner: [presets/plugins.zsh](../presets/plugins.zsh)
- Runtime owner: [tools/antidote.zsh](../tools/antidote.zsh)

Flow:

1. Ensure Antidote exists.
2. In update mode, build plugin source list.
3. Compile bundled plugin loader (`~/.zsh_plugins.zsh`).
4. Source compiled plugin loader.

### Tool registry

- Registry owner: [presets/tools.zsh](../presets/tools.zsh)
- Runtime owner: [tools/essentials/init.zsh](../tools/essentials/init.zsh)

Flow:

1. Resolve OS essentials loader.
2. Load tool registry (including grouped presets).
3. In update mode, install missing tools via `omninstall`.
4. Source per-tool config module from [tools/essentials/config](../tools/essentials/config) when present.

### Install abstraction

Implemented in [core/utils/install.zsh](../core/utils/install.zsh).

- Platform router: macOS -> Homebrew, Linux -> best available package manager.
- Architecture is detected once as `ZSH_ARCH` from `uname -m`.
- Linux priority: apk, apt-get/apt on ARM64 (`aarch64` or `arm64`), brew, rpm-ostree, apt-get/apt, yay. Apt-get is preferred over apt when both exist; apt installer failures propagate to the caller.
- Debian essentials detect either apt-get or apt, skip Linuxbrew on ARM64, and retain Linuxbrew elsewhere. Missing Linuxbrew is provisioned only in update mode.

## Configuration Layers

### Shared config

Owned by [config/init.zsh](../config/init.zsh), which imports:

- defaults from [config/defaults](../config/defaults)
- aliases from [config/alias.zsh](../config/alias.zsh)
- prompt from [config/p10k.zsh](../config/p10k.zsh)
- local shared overlays via [config/local/init.zsh](../config/local/init.zsh)

### Local overlays

Loaded by [config/local/loadLocalConfig.zsh](../config/local/loadLocalConfig.zsh).

Supports:

- non-prefixed local layer
- pre-prefixed local layer
- post-prefixed local layer

Use this for machine-specific or private customizations that should not be committed.

### User command layer

Loaded late from [user](../user).

Design intent:

- Keep personal workflows isolated from framework-level startup internals.

## Extension Guide

### Add a new tool

1. Add tool binary/package mapping in [presets/tools.zsh](../presets/tools.zsh).
2. Optionally add tool-specific config at [tools/essentials/config](../tools/essentials/config).
3. Trigger update run:

```zsh
ZSH_CUSTOM_UPDATE=true zsh
```

### Add a new plugin

1. Add plugin spec in [presets/plugins.zsh](../presets/plugins.zsh).
2. Trigger update run to regenerate plugin bundle:

```zsh
ZSH_CUSTOM_UPDATE=true zsh
```

### Add a new startup hook

- Early hook: create file in [config/pre](../config/pre).
- Late hook: create file in [config/post](../config/post).

### Add user command modules

Create a new script in [user](../user); it is loaded by wildcard import at startup.

## Performance Guidelines

- Keep normal startup side effects low.
- Gate expensive actions under `shouldUpdate` where possible.
- Prefer import modules over large monolithic scripts.
- Avoid network calls in always-on startup path unless required.

## Behavioral Contracts

- Entrypoint remains [init.zsh](../init.zsh).
- Global startup phase order should not change without explicit reason.
- Registries remain source-of-truth for tools/plugins.
