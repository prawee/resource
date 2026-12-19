# release-process Specification

## Purpose

Defines how a catalog version is released from `develop` to `master`, so releases are reviewable, conflict-free, and tagged consistently.

## Requirements

### Requirement: Release through a release branch and PR
A release SHALL be prepared on a `chore/release-vX.Y.Z` branch created from `develop` and merged to `master` only through a pull request assigned to the requesting user.

#### Scenario: Preparing a release
- **WHEN** a user asks to release version `X.Y.Z`
- **THEN** the agent creates `chore/release-vX.Y.Z` from `develop`, pushes it, and opens a PR to `master` with assignee `@me`

#### Scenario: No direct push to master
- **WHEN** a release is prepared
- **THEN** no commit is pushed directly to `master`

### Requirement: README conflicts resolved with develop
When the release branch conflicts with `master` only in `README.md`, the release branch SHALL keep the `develop` version of `README.md` and pass catalog validation.

#### Scenario: Star-refresh divergence
- **WHEN** merging `origin/master` into the release branch conflicts only in `README.md`
- **THEN** the agent keeps the `develop` `README.md` and `python3 scripts/build_readme.py --validate` passes before the PR is opened

#### Scenario: Master already merged into develop
- **WHEN** merging `origin/master` into the release branch reports "Already up to date"
- **THEN** the agent skips conflict resolution and still runs `python3 scripts/build_readme.py --validate` before the PR is opened

### Requirement: Release notes and tag
After the release PR is merged, a GitHub Release `vX.Y.Z` SHALL be created on `master` with notes listing new tools by category and a Full Changelog link from the previous release. When the changes since the previous tag include a new or changed capability, the notes SHALL describe it as well.

#### Scenario: Publishing the release
- **WHEN** the release PR is merged into `master`
- **THEN** the agent creates Release `vX.Y.Z` targeting `master`, marked latest, with notes grouped by category

#### Scenario: Release with new tools and a new capability
- **WHEN** the changes since the previous tag include new tool records and a new capability
- **THEN** the notes list the new tools by name and category and describe the new capability in one line each

### Requirement: Back-merge to develop
After a release, `master` SHALL be merged back into `develop` through a pull request so the branches do not diverge.

#### Scenario: Syncing branches after release
- **WHEN** Release `vX.Y.Z` has been created
- **THEN** the agent opens a PR from `master` to `develop` with assignee `@me`
