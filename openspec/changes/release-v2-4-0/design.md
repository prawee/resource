# Design

## Context

See proposal.md - Why. The release follows the existing `release-process` capability, which already defines the release branch, the `README.md` conflict rule, the GitHub Release, and the back-merge. This change exercises that capability; it introduces no new behavior.

Current state on `develop` (`49b1744`): 275 tool records in 13 categories, every record carrying a `description`. `master` and `develop` were synced by PR #28, so `master` already contains the same content — what remains is the tag and the published release.

## Goals / Non-Goals

**Goals**

- Produce a `v2.4.0` tag on `master` and a GitHub Release marked latest.
- Keep the release notes accurate against the real diff from `v2.3.0`.

**Non-Goals**

- No changes to `scripts/build_readme.py`, `update-readme.yml`, or any spec.
- No catalog content changes: this release ships what is already on `develop`.

## Decisions

**Version `v2.4.0`, a minor bump.** 31 new tool records and two new subcategories (`Penetration Testing`, `Scaping/Crawling`) since `v2.3.0`. Consistent with `v2.3.0`, which was also a minor bump for new tools. Alternative considered: patch, rejected because the record count grew by 13 percent.

**Tag `v3.0` is not counted.** It is not part of the `v2.x` line and has no release notes, so the previous release is `v2.3.0` and the Full Changelog link is `v2.3.0...v2.4.0`.

**The release branch may be a no-op merge.** PR #28 already merged `develop` into `master`. If `chore/release-v2-4-0` merges cleanly with "Already up to date", the spec's existing scenario covers it: skip conflict resolution, still validate, then open the PR. Alternative considered: skip the branch and tag `master` directly, rejected because the spec requires a PR assigned to the requesting user.

**Release notes are grouped by category and derived from the diff.** Generated from `git diff --name-status v2.3.0 master -- tools/` rather than written by hand, so the notes cannot drift from the records.

## Risks / Trade-offs

- [The `Scaping/Crawling` subcategory name contains a typo] → Ship it as-is in `v2.4.0`; renaming is a separate catalog change, not a release concern.
- [`master` and `develop` may drift again while the release is in flight] → Re-check `git rev-list --left-right --count origin/master...origin/develop` before tagging.
- [The `update-readme.yml` workflow on `master` may still be running when the release is published] → Wait for the run to complete before creating the release, so the published `master` matches the notes.

## Migration Plan

1. Create `chore/release-v2-4-0` from `develop`, merge `origin/master`, validate, push, open the PR with `--assignee @me`.
2. Merge the PR, wait for the `master` workflow, create Release `v2.4.0` marked latest.
3. Back-merge `master` into `develop` through a PR.
4. Archive this change.

Rollback: delete the `v2.4.0` tag and the GitHub Release. No data or schema is involved.