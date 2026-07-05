# Repository Split Handover Plan

## Purpose

This document is the handover plan for splitting the current Zsh config monorepo into two repositories:

1. A core framework repository (shared, stable runtime + defaults).
2. A personal overlay repository (user and machine-specific behavior).

It is intended for the next session where both repositories are opened in one workspace.

## Current Baseline (Already Implemented)

The current codebase already includes split-friendly bootstrap support:

- `init.zsh` supports `ZSH_EXTERNAL_PRE_BOOTSTRAP` (optional pre-bootstrap hook).
- Import resolution supports multiple roots in order via:
  - `ZSH_MODULE_ROOTS` (explicit root order), or
  - fallback order: `ZSH_EXTERNAL_ROOT`, `ZSH_EXTERNAL_PATHS`, `ZSH_CUSTOM`.
- Root-level docs/examples now exist for user-facing setup and lifecycle:
  - `TOOLS-PLUGINS-LIFECYCLE.md`
  - `examples/basic-tools-presets.example.zsh`
  - `examples/external-pre-bootstrap.example.zsh`

These changes are the compatibility bridge for the repo split.

## Split Goals

- Keep shell startup stable and fast.
- Separate framework responsibilities from personal customization.
- Allow personal overlays to be loaded without forking core.
- Preserve existing startup phase order and registry-driven plugin/tool setup.
- Keep upgrade path incremental (no big-bang migration required).

## Non-Goals

- Rewriting the startup lifecycle.
- Replacing the import system.
- Breaking compatibility with single-repo usage.
- Introducing heavy startup logic for overlay discovery.

## Target Repository Responsibilities

## Core Repository (shared)

Owns framework and shared defaults:

- `init.zsh`
- `core/`
- `config/defaults/`
- `config/alias.zsh`
- `config/p10k.zsh` (if treated as shared default)
- `tools/`
- `presets/`
- `install.zsh`, `configure.zsh`
- shared docs (`README.md`, architecture/operations docs)

Must not contain machine-private values or personal workflow scripts.

## Personal Repository (overlay)

Owns user and machine-specific behavior:

- `user/` modules
- machine-local pre/post hooks
- personal aliases/functions/theme tweaks
- optional personal tools/plugins preferences
- optional host/team overlays

Should be able to run independently as an overlay mounted on top of core.

## Bootstrap Contract Between Repos

The stable contract is environment-variable based.

Typical `~/.zshrc`:

```zsh
export ZSH_CORE_HOME="$HOME/.config/zsh"
export ZSH_EXTERNAL_PRE_BOOTSTRAP="$HOME/.config/zsh_custom/pre-bootstrap.zsh"
source "$ZSH_CORE_HOME/init.zsh"
```

Typical personal `pre-bootstrap.zsh`:

```zsh
export ZSH_EXTERNAL_ROOT="$HOME/.config/zsh_custom"
# Optional:
# export ZSH_EXTERNAL_PATHS="$HOME/.config/zsh_team:$HOME/.config/zsh_machine"
# export ZSH_MODULE_ROOTS="$ZSH_EXTERNAL_ROOT:$ZSH_CORE_HOME"
```

Contract expectations:

- If no external vars are set, core-only behavior remains unchanged.
- External roots are additive and ordered.
- Startup phase order in core remains unchanged.

## Important Behavioral Detail (Current Import Semantics)

`import` resolves modules across all configured roots and sources all matches in root order.

Implication:

- Same module path in both repos can lead to both being sourced, not strict replacement.

Guidance:

- Prefer additive personal modules with distinct names/paths.
- If overriding shared behavior is required, do it intentionally and document it.
- Consider a future enhancement for explicit override mode if needed.

## Proposed Migration Phases

## Phase 0: Prepare Dual-Repo Workspace

Deliverables:

- Core repo cloned.
- Personal repo cloned.
- Single VS Code workspace with both repos open.

Checklist:

- Confirm both repos are on expected branches.
- Confirm `~/.zshrc` points to core `init.zsh`.
- Confirm personal `pre-bootstrap.zsh` exists and exports `ZSH_EXTERNAL_ROOT`.

## Phase 1: Move Personal Modules

Candidate moves from current repo to personal repo:

- `user/` (primary)
- any machine-specific local behaviors currently tracked as shared
- personal pre/post hooks that are not universal defaults

Approach:

1. Copy modules to personal repo preserving import-compatible paths.
2. Keep core copies temporarily during transition if needed.
3. Remove/migrate in core once parity is verified.

Validation:

- Normal shell startup works.
- Commands from moved `user/` modules remain available.

## Phase 2: Separate Shared vs Personal Config

Review `config/` and split by responsibility:

- Keep shared defaults in core.
- Move personal preference files to personal repo.
- Preserve local loader behavior for host-only files.

Validation:

- No personal secrets/host assumptions remain in core tracked files.
- Core remains usable by another machine/user with minimal local setup.

## Phase 3: Tools/Plugins Policy Hardening

Keep source of truth in core presets by default, then layer personal additions in overlay.

Decisions to lock:

- Which plugins/tools are always core defaults.
- Which are personal-only additions.
- Whether personal repo appends or selectively replaces defaults.

Validation:

- Update mode (`ZSH_CUSTOM_UPDATE=true`) installs expected tools.
- Plugin bundle generation remains deterministic.

## Phase 4: Documentation and Onboarding Finalization

Update docs in both repos:

- Core README: shared usage + overlay contract.
- Personal README: expected structure + local setup steps.
- Handover notes for future maintenance.

Validation:

- A fresh machine can bootstrap with docs only.

## Ownership Matrix (After Split)

- Runtime framework internals: core
- Import/cleanup/debug bootstrap: core
- Shared plugin/tool registries: core
- Personal commands/workflows: personal
- Host-specific secrets/paths: untracked local files in home directory
- Team overlays (optional): separate overlay root(s)

## Risk Register and Mitigations

## Risk: duplicate module path loaded from both roots

Mitigation:

- Naming conventions for personal modules.
- Keep overrides explicit and documented.
- Add guard env flags where duplicate behavior is unsafe.

## Risk: startup regression during move

Mitigation:

- Migrate in phases; validate each phase with normal and update startup.
- Keep rollback branch points.

## Risk: plugin/tool drift between repos

Mitigation:

- Keep default registry in core.
- Keep personal delta small and documented.

## Risk: hidden machine dependencies

Mitigation:

- Move machine-specific behavior to local untracked files.
- Test on clean shell startup with minimal env.

## Validation Plan (Per Phase)

Run after each significant change:

```zsh
zsh -n path/to/changed-file.zsh
```

Broad syntax pass:

```zsh
rg --files -g '*.zsh' | while read -r f; do zsh -n "$f" || echo "SYNTAX_ERROR $f"; done
```

Runtime smoke tests:

```zsh
zsh -i -c exit
ZSH_CUSTOM_UPDATE=true zsh -i -c exit
ZSH_DEBUG=true zsh -i -c exit
```

Overlay resolution smoke test:

```zsh
ZSH_DEBUG='core.bootstrap.import' zsh -i -c exit
```

## Execution Plan For Next Session (Actionable)

1. Open both repos in one workspace.
2. Confirm bootstrap contract variables and `~/.zshrc` wiring.
3. Move `user/` content into personal repo (first migration slice).
4. Validate command availability and startup.
5. Move personal-only config slices from `config/` into personal repo.
6. Re-run validation matrix.
7. Update docs in both repos to reflect final ownership.
8. Release with two-commit flow in each repo:
   - code/docs commit
   - hash-based changelog commit

## Suggested Branch Strategy

Core repo:

- `feat/split-core-personal-bootstrap`
- `feat/split-core-cleanup`

Personal repo:

- `feat/adopt-core-overlay-contract`
- `feat/migrate-user-modules`

Keep changes small and mergeable per phase.

## Definition Of Done

The split is complete when:

- Core repo can boot standalone.
- Personal repo overlays load cleanly on top of core.
- Startup behavior is equivalent or intentionally improved.
- Shared vs personal ownership is clearly documented.
- Validation matrix passes in both normal and update modes.
- Both repos have release entries documenting the migration.

## Notes For Next Agent Session

- Preserve startup phase order in core.
- Avoid heavy refactors unless required by split constraints.
- Prefer module moves over behavior rewrites.
- Treat import-root ordering as a compatibility API.
- If introducing override semantics, make it opt-in and documented.
