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

- `release-process`: extend "Release notes and tag" so that notes also describe any new or changed capability, not only new tools by category.

## Impact

- Branch `chore/release-v2-3-0`, PR to `master`
- GitHub Release and tag `v2.3.0` on `master`
- `develop` after a back-merge from `master`
- 7 new tool records reach `master`, bringing the catalog to 244 records in 13 categories
- a `license` field on all 244 records and license text in every matching README entry
