# Design

## Version

`v2.2.0`. The repository's release line is `v2.x` (latest Release `v2.1.3`). The `v3.0` tag comes from the unrelated `openship` remote, is not in `develop` history, and is ignored.

## README conflict

`update-readme.yml` commits `chore: refresh repository stars` on both `master` and `develop`, so the branches diverge on `README.md` only. Every other file on `master` is already in `develop`. Resolve by keeping the `develop` README, which lists all 237 tools; the star-refresh workflow regenerates it on `master` after merge.

## Steps

1. `chore/release-v2.2.0` from `develop`; `git merge origin/master`; `git checkout --ours README.md`.
2. `python3 scripts/build_readme.py --validate`.
3. PR to `master` with `--assignee @me`; body lists new tools by category and workflow changes.
4. After merge: `gh release create v2.2.0 --target master` with notes in the `v2.1.3` format and a Full Changelog link `v2.1.3...v2.2.0`.
5. Back-merge `master` into `develop` via a PR so the next release does not conflict.

## Out of scope

Preventing the README divergence permanently, for example by running star refresh only on `master`. That is a separate change.
