# Proposal

## Why

Adding a tool to the catalog is a small, repetitive change: one record file plus a README refresh. Running the full OpenSpec lifecycle (branch, proposal, archive, PR) for each addition adds too much overhead. Tool additions should be committed and pushed directly to `develop`.

## What Changes

- Tool additions (via the `add-tool-to-catalog` skill) no longer create an OpenSpec change, a feature branch, or a PR.
- Tool additions are committed and pushed directly to `develop`, followed by `scripts/update-readme.sh`.
- All other changes still follow the OpenSpec-first workflow with branch-per-change.
- Update `AGENTS.md` and `.agents/skills/add-tool-to-catalog/SKILL.md` to match.

## Capabilities

### New Capabilities

(none)

### Modified Capabilities

- `openspec-first-workflow`: tool additions are exempt from the OpenSpec lifecycle and branch-per-change, and are pushed directly to `develop`.

## Impact

- `AGENTS.md`
- `.agents/skills/add-tool-to-catalog/SKILL.md`
- `openspec/specs/openspec-first-workflow/spec.md` (via sync)
