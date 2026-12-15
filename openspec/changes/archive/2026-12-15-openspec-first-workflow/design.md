# Design

## Context

See proposal.md for motivation. The project currently works directly on `develop`. OpenSpec is already set up with the `spec-driven` schema. The `add-tool-to-catalog` skill and `update-readme.sh` script both hardcode `develop`.

## Goals / Non-Goals

**Goals:**
- Enforce OpenSpec as the primary workflow for all changes.
- Require a new branch for every change.
- Make `update-readme.sh` branch-agnostic.
- Update the GitHub Actions workflow to work with feature branches.

**Non-Goals:**
- Changing the OpenSpec schema or adding new schemas.
- Modifying `scripts/build_readme.py`.
- Changing the catalog format or tool record structure.

## Decisions

1. **Branch naming convention: `<type>/<short-description>`.** Uses conventional commit types (`feat`, `fix`, `chore`, `docs`, `refactor`) for consistency. Alternative: auto-generated names — rejected because human-readable names are easier to find in `git branch`.

2. **`update-readme.sh` uses current branch dynamically.** Instead of hardcoding `develop`, the script reads `git branch --show-current` and pushes to whatever branch is active. Alternative: accept a `--branch` flag — rejected because the current branch is already the right target and adding a flag adds complexity.

3. **GitHub Actions triggers on `develop` push (not feature branches).** Feature branches are for development; the README refresh should happen when changes land on `develop` via PR merge. Alternative: trigger on all branches — rejected because it would create unnecessary commits on feature branches.

4. **`add-tool-to-catalog` skill wraps the OpenSpec lifecycle.** The skill creates a branch, creates an openspec change, implements the tool record, then archives. This keeps the skill self-contained while enforcing the workflow.

## Risks / Trade-offs

- **More steps for simple tool additions** → Acceptable; the user explicitly requested this workflow. The skill automates the overhead.
- **Branch proliferation** → Mitigated by archiving and suggesting PRs; branches can be cleaned up after merge.
