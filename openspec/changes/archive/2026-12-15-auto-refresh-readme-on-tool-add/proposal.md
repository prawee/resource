# Proposal

## Why

When a new tool is added to the catalog, `README.md` is not updated until the GitHub Actions workflow runs on `master`. This leaves a gap where the generated README on `develop` is stale. A local script (`scripts/update-readme.sh`) now exists that fetches live star counts, regenerates README, and pushes. The `add-tool-to-catalog` skill should call this script as part of its workflow so every agent gets a fresh README automatically.

## What Changes

- Update the `add-tool-to-catalog` skill (`.agents/skills/add-tool-to-catalog/SKILL.md`) to add a new step 8 that runs `bash scripts/update-readme.sh` after committing the new tool record.
- The skill falls back to `--offline` mode when no GitHub token is available.
- No changes to `scripts/update-readme.sh` or `scripts/build_readme.py` — they already exist and work.

## Capabilities

### New Capabilities

- `catalog-readme-refresh`: Ensures README.md is regenerated and pushed whenever a new tool is added to the catalog, keeping the generated README in sync on `develop`.

### Modified Capabilities

(none)

## Impact

- `.agents/skills/add-tool-to-catalog/SKILL.md` — new step added to the workflow.
- All agents that use the `add-tool-to-catalog` skill will now trigger a README refresh after adding a tool.
- No breaking changes; the script handles its own branch check, commit, and push.
