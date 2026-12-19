# Design

## Version

`v2.3.0`, a minor bump from `v2.2.1`.

Why minor and not patch:

- New user-visible behaviour: every README entry may now end with `— License: <SPDX>`, and `build_readme.py` gained a `--licenses` mode (+76/-1 lines).
- New capability `tool-license` (3 requirements) synced into `openspec/specs/`.
- 7 new catalog tools: Swarmpit, Dockhand, Opensky, Pangolin, 1Panel, Freefall, OpenWorkflow (244 records, 13 categories).

Why not major: `license` is optional, entries without it render byte-identically, nothing was removed or renamed.

The existing tag `v3.0` is not considered: it comes from the `openship` remote and is not in `develop`'s history, so continuing from it would skip the released line.

## Branch state

Measured on 2026-12-19 after the planning commits: `origin/master` is 5 commits ahead of `origin/develop` and `develop` is 33 ahead. The 5 master-only commits are all `chore: refresh repository stars`.

A dry run with `git merge-tree --write-tree --name-only origin/develop origin/master` reports a conflict in `README.md` only, which matches the expected star-refresh divergence.

Re-measure with `git rev-list --left-right --count origin/master...origin/develop` before starting step 1, since the README workflow may have added commits since.

## Steps

1. `chore/release-v2-3-0` from `develop`; `git merge origin/master`, resolve `README.md` by taking the `develop` side.
2. `python3 scripts/build_readme.py --validate` and `openspec validate --all --strict`.
3. PR to `master` with assignee `@me`.
4. After merge: `gh release create v2.3.0 --target master --latest` with notes in the `v2.2.1` format, listing the 7 new tools and the license capability, plus Full Changelog `v2.2.1...v2.3.0`.
5. Back-merge `master` into `develop` via a PR with assignee `@me`.
