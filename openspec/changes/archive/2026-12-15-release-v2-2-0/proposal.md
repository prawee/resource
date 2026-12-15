# Proposal

## Why

Since `v2.1.3`, `develop` has gained 23 new tools and a new OpenSpec-based workflow. These should be released to `master` as `v2.2.0`. A direct PR from `develop` to `master` conflicts on `README.md` because the star-refresh workflow commits separately to each branch, so the release needs a defined process.

## What Changes

- Define the release process: a `chore/release-vX.Y.Z` branch from `develop`, merge `origin/master` into it, resolve `README.md` conflicts with the `develop` version, validate, open a PR to `master` with assignee `@me`, create the GitHub Release after merge, then merge `master` back into `develop`.
- Apply it for `v2.2.0` (minor bump: new tools and workflow, no breaking changes).

## Capabilities

### New Capabilities

- `release-process`: how a catalog version is released from `develop` to `master`.

### Modified Capabilities

(none)

## Impact

- Branch `chore/release-v2.2.0`, PR #16 to `master`
- GitHub Release and tag `v2.2.0` on `master`
- `develop` after a back-merge from `master`
- No changes to tool records or scripts
