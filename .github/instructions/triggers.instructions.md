# Agent Triggers

This file defines specific phrases that trigger automated workflows.

## `ship it`

**Trigger:** User says "ship it".

**Action:** Execute the **AI Release Flow**.
1.  Ensure all current work is complete and verified.
2.  Follow the steps in [.github/instructions/release_flow.md](release_flow.md):
    *   Stage and commit code changes (Conventional Commits).
    *   Update `CHANGELOG.md` with the commit hash.
    *   Commit the `CHANGELOG.md` update.
3.  Verify the commit history is correct.
