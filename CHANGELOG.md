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

## Unreleased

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
