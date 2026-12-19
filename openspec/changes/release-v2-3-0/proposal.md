# Proposal

## Why

Since `v2.2.1`, `develop` has gained a new capability (the optional `license` field with `--licenses` fill and license text in README entries) and 7 new catalog tools. `master` has none of it. These changes should be released as `v2.3.0`.

## What Changes

- Release `develop` to `master` as `v2.3.0` following the existing `release-process` spec.
- Minor bump: new user-visible behaviour in README entries and a new `tool-license` capability, no breaking changes.

## Capabilities

### New Capabilities

(none; `tool-license` already exists in `openspec/specs/`)

### Modified Capabilities

- `release-process`: clarify that a release whose branch already contains `master` proceeds without conflict resolution, and that the release notes list both new tools and new capabilities.

## Impact

- Branch `chore/release-v2-3-0`, PR to `master`
- GitHub Release and tag `v2.3.0` on `master`
- `develop` after a back-merge from `master`
- 7 new tool records and a `license` field on all 244 records reach `master`
