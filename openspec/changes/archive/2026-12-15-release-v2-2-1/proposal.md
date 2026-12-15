# Proposal

## Why

Since `v2.2.0`, `develop` has gained workflow and build fixes (PR #18–#21) that are not on `master`. In particular, `update-readme.yml` on `master` still builds before pulling and has no push retry, so star-refresh runs on `master` can still be rejected. These fixes should be released as `v2.2.1`.

## What Changes

- Release `develop` to `master` as `v2.2.1` following the existing `release-process` spec.
- Patch bump: no new tools, no breaking changes; only fixes to scripts, workflow, agent docs, and specs.

## Capabilities

### New Capabilities

(none)

### Modified Capabilities

- `release-process`: clarify that a release with no `README.md` conflict proceeds without conflict resolution.

## Impact

- Branch `chore/release-v2.2.1`, PR to `master`
- GitHub Release and tag `v2.2.1` on `master`
- `develop` after a back-merge from `master`
- No changes to tool records
