# Proposal

## Why

Currently, every change (adding tools, editing skills, updating scripts) is done directly on `develop` without a formal planning step. This makes it hard to track what changed and why, and increases the risk of inconsistent work across agents. The project should use OpenSpec as the primary workflow for all changes, and every change should start on a new branch.

## What Changes

- Update `AGENTS.md` to require OpenSpec for every change: proposal → implement → archive.
- Update `AGENTS.md` to require checking out a new branch for every change.
- Update `add-tool-to-catalog` skill to follow the OpenSpec workflow: create a branch, create an openspec change, implement, archive.
- Update `scripts/update-readme.sh` to accept a branch name parameter instead of hardcoding `develop`.
- Update `.github/workflows/update-readme.yml` to also trigger on feature branches (not just `master`).

## Capabilities

### New Capabilities

- `openspec-first-workflow`: All changes in this project must go through the OpenSpec proposal → implement → archive lifecycle, starting on a dedicated branch.

### Modified Capabilities

(none)

## Impact

- `AGENTS.md` — rewritten to enforce OpenSpec-first workflow and branch-per-change.
- `.agents/skills/add-tool-to-catalog/SKILL.md` — updated to follow OpenSpec workflow.
- `scripts/update-readme.sh` — accepts branch name instead of hardcoding `develop`.
- `.github/workflows/update-readme.yml` — triggers on feature branches.
- All future changes will follow this workflow.
