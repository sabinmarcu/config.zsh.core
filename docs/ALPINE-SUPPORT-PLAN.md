# Alpine Support Plan

## Current State

- `core/constants/os.zsh` only classifies the platform as `linux` or `macos`, so Alpine is currently indistinguishable from other Linux distributions.
- `core/utils/install.zsh` selects installers by available commands in this order: `brew`, `rpm-ostree`, `apt-get`, `yay`.
- There is no `apk` branch today, so Alpine falls through to the generic Linux error path.
- Tool setup is split across two places:
  - package installation is handled through `omninstall`
  - binary-specific configuration is sourced later from `tools/essentials/config`
  - some provisioning also happens in `config/pre`, which creates overlap

## Goal

Add first-class Alpine support without making startup more fragile or duplicating tool logic across the config tree.

## Plan

1. Detect Alpine explicitly.
   - Extend OS detection so Alpine can be distinguished from generic Linux.
   - Prefer a non-invasive check such as `/etc/os-release` or `ID=alpine` while keeping existing `linux` behavior intact for everything else.

2. Add an `apk` installer path.
   - Add an `_apk_install` helper in `core/utils/install.zsh`.
   - Route Alpine to `apk add --no-cache` before the generic Linux fallback logic.
   - Keep the install abstraction centralized in `omninstall` so callers do not need distro-specific branches.

3. Normalize package naming for Alpine.
   - Audit `presets/tools.zsh` for package names that are distro-specific today.
   - Add Alpine package names where they differ from Debian, Arch, or Fedora naming.
   - Prefer a single registry shape that can carry distro-specific package values instead of hard-coding conditionals in runtime config.

4. Separate installation from configuration more cleanly.
   - Keep package acquisition in the installer/registry layer.
   - Keep tool shell setup in `tools/essentials/config` only.
   - Move any remaining tool setup logic out of `config/pre` unless it truly must run before the rest of startup.

5. Verify the Alpine path end-to-end.
   - Build and run the test harness image on Alpine.
   - Confirm `omninstall` chooses `apk` when the platform is Alpine.
   - Confirm tool-specific config files still source after the binary exists.

## Open Questions

- Should Alpine be modeled as its own platform value, or should it remain `linux` with installer selection driven by distro detection?
- Do we want per-distro package values in `presets/tools.zsh`, or a small lookup layer that maps a logical tool name to the right package name?
- Which current `config/pre` tool bootstraps are genuinely early-boot requirements versus candidates for migration into `tools/essentials/config`?

## Recommended First Implementation Slice

- Add Alpine detection.
- Add `apk` support in `core/utils/install.zsh`.
- Update a small representative tool set in `presets/tools.zsh` if package names differ on Alpine.
- Run the Alpine container harness and update the plan after the first real install/test pass.