# AI Release Flow

For any code-change task, follow this two-commit flow:

1. Commit code changes first.
2. Update [CHANGELOG.md](CHANGELOG.md) with a section keyed by the code commit hash.
3. Commit the changelog update as a separate commit.

### Commit format requirements

- Use Conventional Commits.
- Specify a scope when possible.
- Preferred examples: `fix(zsh): ...`, `docs(changelog): ...`, `chore(release): ...`.
