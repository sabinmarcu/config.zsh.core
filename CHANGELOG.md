# Changelog

All notable changes to this repository should be documented in this file.

This changelog is commit-hash based, not version based.

## Format Rules

- Use commit hashes as section headers.
- Record one changelog section per code or docs commit.
- Do not create release-version sections.
- Keep sections concise and action-oriented.

## Entry Template

## <commit-hash> - <YYYY-MM-DD>

### Commit
- <conventional commit title>

### Added
- None.

### Changed
- None.

### Fixed
- None.

### Removed
- None.

### Security
- None.

## 48f6be951bac146fdf464d3d5ed8baaaece470ad - 2026-12-12

### Commit
- feat(tools): use apt on ARM64 Debian systems

### Added
- Exported `ZSH_ARCH` from startup architecture detection.

### Changed
- ARM64 Debian systems, including 64-bit Raspberry Pi OS, skip Linuxbrew and prefer apt-get/apt for tool installation even when Brew is available.
- Other Debian systems retain Linuxbrew, with missing installations provisioned only in update mode.
- Documented architecture-aware package-manager selection and native Debian package names.

### Fixed
- Recognized apt-get-only Debian systems and reused apt-get/apt selection for Linuxbrew build dependencies.
- Preserved apt package argument boundaries and propagated installer failures.

### Removed
- None.

### Security
- None.

## 3ee3bcd - 2026-09-03

### Commit
- docs(repo): drop stale split handover and lifecycle guides

### Added
- None.

### Changed
- Pointed the README quick start at [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for lifecycle-aware tools/plugins customization.

### Fixed
- Fixed dangling documentation links in the [README.md](README.md) documentation index.

### Removed
- Removed `REPO-SPLIT-HANDOVER.md`, superseded by [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) and [docs/OPERATIONS.md](docs/OPERATIONS.md).
- Removed `TOOLS-PLUGINS-LIFECYCLE.md`, superseded by [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

### Security
- None.

## 4d557df - 2026-09-03

### Commit
- feat(core): detect agent shells and neutralize aliases

### Added
- Added agent shell detection in [core/utils/agent.zsh](core/utils/agent.zsh), exposing `isAgentShell` and `_applyAgentShellFixups`.
- Added `ZSH_FORCE_AGENT_SHELL` and `ZSH_DISABLE_AGENT_SHELL` overrides, plus an exported `ZSH_AGENT_SHELL` marker.
- Added a vendored `bat` config at [tools/essentials/config/bat.zsh](tools/essentials/config/bat.zsh) replacing the `fdellwing/zsh-bat` plugin.
- Added an "Agent Shells" section to [docs/OPERATIONS.md](docs/OPERATIONS.md).

### Changed
- Startup now runs `_applyAgentShellFixups` after user modules in [init.zsh](init.zsh), removing all aliases and disabling alias expansion for agent-driven shells.
- [tools/essentials/config/delta.zsh](tools/essentials/config/delta.zsh) exports `GIT_PAGER=cat` and skips global git config writes in agent shells.

### Fixed
- Fixed agent-run commands resolving to interactive aliases and pagers (for example `cat` resolving to `bat`).

### Removed
- None.

### Security
- None.

## 139236c - 2026-07-08

### Commit
- fix(zsh): harden bootstrap and compinit loading

### Added
- Added a bob bootstrap hook at [config/post/bob.zsh](config/post/bob.zsh).
- Added a dedicated compinit pre-hook at [config/pre/compinit.zsh](config/pre/compinit.zsh).

### Changed
- Switched bootstrap imports to `import`-based resolution in [tools/essentials/init.zsh](tools/essentials/init.zsh) and [tools/antidote.zsh](tools/antidote.zsh).
- Hardened wildcard resolution in [core/bootstrap/import.zsh](core/bootstrap/import.zsh) and expanded XDG defaults in [core/constants/env.zsh](core/constants/env.zsh).
- Centralized compinit setup in [core/utils/compinit.zsh](core/utils/compinit.zsh) and [config/post/compinit.zsh](config/post/compinit.zsh).

### Fixed
- Made compinit initialization resilient when `compdef` is still unavailable during startup.

### Removed
- None.

### Security
- None.

## 3c6f4d7 - 2026-07-26

### Commit
- feat(bootstrap): support directory glob resolution in import

### Added
- `zsh_resolve` in [core/bootstrap/import.zsh](core/bootstrap/import.zsh) now falls back to globbing `*.zsh` files when a bare directory path has no `init.zsh`.

### Changed
- None.

### Fixed
- None.

### Removed
- Removed preset files: [presets/plugins.zsh](presets/plugins.zsh), [presets/sesh.zsh](presets/sesh.zsh), [presets/tools.zsh](presets/tools.zsh), [presets/yazi.zsh](presets/yazi.zsh).
- Removed [user/init.zsh](user/init.zsh) overlay hook stub.

### Security
- None.

## Unreleased

## cec7fa4 - 2026-07-26

### Commit
- fix(config): preload grok paths before compinit

### Added
- None.

### Changed
- Preloaded `~/.grok/bin` into `PATH` and `~/.grok/completions/zsh` into `fpath` in [config/pre/compinit.zsh](config/pre/compinit.zsh) when those directories exist.

### Fixed
- None.

### Removed
- None.

### Security
- None.

### Added
- None.

### Changed
- None.

### Fixed
- None.

### Removed
- None.

### Security
- None.

## af30cdc - 2026-07-05

### Commit
- fix(zsh): resolve proto detection path ordering

### Added
- None.

### Changed
- None.

### Fixed
- Fixed proto bootstrap detection by prepending `$HOME/.proto/bin` and `$HOME/.proto/shims` before `command -v proto` checks in [config/pre/proto.zsh](config/pre/proto.zsh).

### Removed
- None.

### Security
- None.

## 28cefc3 - 2026-07-05

### Commit
- feat(zsh): split core and personal bootstrap flows

### Added
- Added split handover documentation in [REPO-SPLIT-HANDOVER.md](REPO-SPLIT-HANDOVER.md).
- Added Alpine support implementation plan in [docs/ALPINE-SUPPORT-PLAN.md](docs/ALPINE-SUPPORT-PLAN.md).
- Added minimal reserved user hook module in [user/init.zsh](user/init.zsh).

### Changed
- Updated install/configure bootstrap flows with configurable defaults and repository-specific clone targets in [install.zsh](install.zsh) and [configure.zsh](configure.zsh).
- Updated Linux installer routing to support Alpine `apk` detection and install handling in [core/utils/install.zsh](core/utils/install.zsh).
- Updated startup and split-related documentation in [README.md](README.md), [AGENTS.md](AGENTS.md), [.github/copilot-instructions.md](.github/copilot-instructions.md), and [docs/AGENT-PLAYBOOK.md](docs/AGENT-PLAYBOOK.md).

### Fixed
- Fixed configure flow to derive repository root from script path and run first update after setup in [configure.zsh](configure.zsh).

### Removed
- Removed personal workflow command modules from core `user/` to keep the repository overlay-safe.

### Security
- None.

## 94bf0f9 - 2026-07-05

### Commit
- docs(zsh): clarify tools and plugin setup examples

### Added
- Added lifecycle guide at [TOOLS-PLUGINS-LIFECYCLE.md](TOOLS-PLUGINS-LIFECYCLE.md) describing startup order and where to define tools/plugins overrides.
- Added a direct array-based setup example at [examples/basic-tools-presets.example.zsh](examples/basic-tools-presets.example.zsh).
- Added an external overlay bootstrap example at [examples/external-pre-bootstrap.example.zsh](examples/external-pre-bootstrap.example.zsh).

### Changed
- Updated [README.md](README.md) to reference the new root lifecycle guide and updated example-driven setup flow.

### Fixed
- None.

### Removed
- None.

### Security
- None.

## 0c6bbcb - 2026-07-05

### Commit
- feat(zsh): support external module overlays and bootstrap hook

### Added
- Added optional external pre-bootstrap sourcing via `ZSH_EXTERNAL_PRE_BOOTSTRAP` in [init.zsh](init.zsh).
- Added multi-root module lookup support in [core/bootstrap/import.zsh](core/bootstrap/import.zsh).

### Changed
- Updated import resolution to support configurable root precedence using `ZSH_MODULE_ROOTS`, `ZSH_EXTERNAL_ROOT`, and `ZSH_EXTERNAL_PATHS` in [core/bootstrap/import.zsh](core/bootstrap/import.zsh).
- Updated documentation for startup flow and external overlay behavior in [README.md](README.md) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

### Fixed
- None.

### Removed
- None.

### Security
- None.

## f2048bb - 2026-07-04

### Commit
- fix(zsh): harden install and configure bootstrap flow

### Added
- Added archive-based installer fallback that supports both `main` and `master` branches in [install.zsh](install.zsh).
- Added reusable helper functions for backup, fetch, clone, and first-run bootstrap orchestration in [install.zsh](install.zsh) and [configure.zsh](configure.zsh).

### Changed
- Made install/configure flows idempotent for existing `.zshrc` symlink targets in [install.zsh](install.zsh) and [configure.zsh](configure.zsh).
- Switched first-run bootstrap checks to non-interactive validation execution in [install.zsh](install.zsh) and [configure.zsh](configure.zsh).
- Tightened Linux package manager detection checks in [core/utils/install.zsh](core/utils/install.zsh).

### Fixed
- Fixed installer behavior for curl-piped usage by removing assumptions about local archive file names and extraction paths in [install.zsh](install.zsh).
- Fixed unsafe backup behavior by preventing silent overwrite of existing `.old` backups in [install.zsh](install.zsh) and [configure.zsh](configure.zsh).

### Removed
- None.

### Security
- None.

## 4b0270b - 2026-07-04

### Commit
- feat(zsh): migrate neovim provisioning from bob to proto

### Added
- Added release skill documentation at [.github/skills/release-flow/SKILL.md](.github/skills/release-flow/SKILL.md).
- Added `_prependPath` helper in [core/utils/path.zsh](core/utils/path.zsh).

### Changed
- Migrated Neovim provisioning from bob to proto in [config/pre/proto.zsh](config/pre/proto.zsh).
- Added proto neovim plugin bootstrapping and install support in update mode in [config/pre/proto.zsh](config/pre/proto.zsh).
- Updated tool setup to source tool config only when the tool binary exists in [tools/essentials/init.zsh](tools/essentials/init.zsh).

### Fixed
- Guarded gpg SSH agent setup behind `gpgconf` availability in [config/post/gpg.zsh](config/post/gpg.zsh).
- Ensured post compinit fallback autoloads completions in [config/post/compinit.zsh](config/post/compinit.zsh).

### Removed
- Removed bob-based pre-boot Neovim path wiring by deleting [config/pre/bob.zsh](config/pre/bob.zsh).
- Removed package-manager nvim provisioning entry from [presets/tools.zsh](presets/tools.zsh).

### Security
- None.

## 21bfbbb - 2026-07-04

### Commit
- fix(zsh): resolve startup and installer issues

### Added
- None.

### Changed
- Added compinit initialization guards to avoid duplicate initialization paths.

### Fixed
- Fixed invalid local declaration syntax in [configure.zsh](configure.zsh).
- Fixed install flow command checks and clone fallback handling in [install.zsh](install.zsh).
- Fixed local override loader to check expanded path in [config/local/loadLocalConfig.zsh](config/local/loadLocalConfig.zsh).
- Fixed tmux session-manager path update typo in [config/post/t.zsh](config/post/t.zsh).
- Fixed repository sync status variable typo in [user/config.zsh](user/config.zsh).
- Fixed shwordsplit option restoration check in [tools/antidote.zsh](tools/antidote.zsh).
- Fixed eza compatibility alias to use resolved ls binary in [tools/essentials/config/eza.zsh](tools/essentials/config/eza.zsh).

### Removed
- None.

### Security
- None.

## 62b3e27 - 2026-07-04

### Commit
- docs: add contribution guide and changelog baseline

### Added
- Initial documentation baseline:
  - [README.md](README.md)
  - [AGENTS.md](AGENTS.md)
  - [.github/copilot-instructions.md](.github/copilot-instructions.md)
  - [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
  - [docs/OPERATIONS.md](docs/OPERATIONS.md)
  - [docs/AGENT-PLAYBOOK.md](docs/AGENT-PLAYBOOK.md)
  - [CONTRIBUTING.md](CONTRIBUTING.md)

### Changed
- Documentation index updated in [README.md](README.md).

### Fixed
- None.

### Removed
- None.

### Security
- None.

## 7b09b68 - 2026-09-08

### Commit
- chore(agentic): refactor agent instructions and triggers

### Added
- Agent instruction modules (.github/instructions/*.instructions.md)

### Changed
- Updated AGENTS.md to use new instruction links

### Removed
- .github/copilot-instructions.md

### Security
- None.

## 5fbc087 - 2026-09-08

### Commit
- chore(proto): configure global directory for npm packages

### Added
- PROTO_GLOBALS_DIR environment variable

### Changed
- Updated Node paths to include PROTO_GLOBALS_DIR/bin

### Removed
- None.

### Security
- None.
