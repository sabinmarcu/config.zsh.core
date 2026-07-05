# Agent Playbook

Practical instructions for AI agents making changes in this repository.

This playbook applies to the core/shared repository in the split setup.

## First Principles

- Keep behavior stable unless a requested change requires alteration.
- Preserve startup sequence in [init.zsh](../init.zsh).
- Route new functionality through existing module boundaries.

## Edit Placement Map

- Core loader/debug/cleanup internals: [core/bootstrap](../core/bootstrap)
- Shared shell defaults: [config/defaults](../config/defaults)
- Aliases and prompt behavior: [config/alias.zsh](../config/alias.zsh), [config/p10k.zsh](../config/p10k.zsh)
- Tool runtime and installs: [tools/essentials](../tools/essentials)
- Plugin runtime: [tools/antidote.zsh](../tools/antidote.zsh)
- Registry declarations: [presets](../presets)
- Overlay handoff hook only: [user/init.zsh](../user/init.zsh)

Personal workflows and machine-specific command modules belong in the personal overlay repository.

## Recommended Change Patterns

### Add feature with low risk

1. Add a new module file in the closest existing folder.
2. Wire it using `import` in the owning init or preset file.
3. Keep side effects scoped to that module.
4. Validate with `zsh -n` and quick interactive startup checks.

### Modify tool or plugin behavior

1. Update registry in [presets/tools.zsh](../presets/tools.zsh) or [presets/plugins.zsh](../presets/plugins.zsh)
2. Add or edit per-tool config in [tools/essentials/config](../tools/essentials/config) if needed.
3. Test in update mode and normal mode.

Split guidance:

- Keep shared defaults in core presets.
- If behavior is personal/machine-specific, place same-path preset modules in the personal overlay repo instead of editing core.

### Modify startup internals

1. Keep cleanup registration coherent (`_cleanup` for temporary helpers).
2. Avoid new global symbols unless they are intentionally user-facing.
3. Do not reorder global phase boundaries without explicit request.
4. Preserve import-root semantics used by overlays (`ZSH_EXTERNAL_ROOT`, `ZSH_EXTERNAL_PATHS`, `ZSH_MODULE_ROOTS`).

## Validation Matrix

After edits, run:

```zsh
zsh -n <changed-file>.zsh
```

For broad changes:

```zsh
rg --files -g '*.zsh' | while read -r f; do zsh -n "$f" || echo "SYNTAX_ERROR $f"; done
```

Behavior checks:

```zsh
zsh -i -c exit
ZSH_CUSTOM_UPDATE=true zsh -i -c exit
```

Debug checks:

```zsh
ZSH_DEBUG=true zsh -i -c exit
```

## Safety Checklist

- No secrets committed.
- No machine-specific paths hard-coded in shared defaults unless already standardized.
- No expensive network/install actions in normal startup path.
- No regressions in update mode behavior.
- No personal command modules committed into core.

## Documentation Expectations

When changing behavior:

- Update [README.md](../README.md) for user-visible behavior.
- Update [AGENTS.md](../AGENTS.md) if the architecture contract changed.
- Update [docs/ARCHITECTURE.md](ARCHITECTURE.md) when module boundaries or load flow change.

## Commit And Changelog Flow

Use this flow for code work:

1. Commit code changes first using Conventional Commits, with scope when possible.
2. Update [CHANGELOG.md](../CHANGELOG.md) with a commit-hash section that references the code commit hash.
3. Commit only the changelog update as a separate commit.

Examples:

- `fix(zsh): resolve path loader typo`
- `docs(changelog): record fix(zsh) commit 1234abc`
