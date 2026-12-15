# Proposal

## Why

Two workflow gaps showed up while adding tools and releasing v2.2.0:

1. Tool additions are pushed directly to `develop`, and `update-readme.yml` then refreshes `README.md` on `develop`. The skill also tells the agent to run `scripts/update-readme.sh` locally, which races the workflow: the local push is rejected because the bot already pushed an identical README.
2. The user wants every PR assigned to themselves (`@me`), but the rule is not written in the project, so other agents do not follow it.

## What Changes

- Tool additions on `develop` no longer run `scripts/update-readme.sh` locally. After pushing the record, the agent waits for the `update-readme.yml` run on that commit, pulls the bot's README commit, and confirms the new entry appears. `scripts/update-readme.sh` is still used on other branches, and as a fallback when the workflow fails.
- Every PR the agent opens SHALL use `--assignee @me`.
- Fix the stale `catalog-readme-refresh` branch-safety requirement so it matches the script, which refuses only `master`/`main`.
- Update `AGENTS.md` and `.agents/skills/add-tool-to-catalog/SKILL.md`.

## Capabilities

### New Capabilities

(none)

### Modified Capabilities

- `catalog-readme-refresh`: README refresh after a tool addition on `develop` is done by CI, not the local script; branch safety matches the script.
- `openspec-first-workflow`: tool additions on `develop` rely on CI for README refresh; PRs are assigned to `@me`.

## Impact

- `AGENTS.md`
- `.agents/skills/add-tool-to-catalog/SKILL.md`
- `openspec/specs/catalog-readme-refresh/spec.md` and `openspec/specs/openspec-first-workflow/spec.md` (via sync)
- No script or workflow code changes
