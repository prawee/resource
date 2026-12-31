# Tasks

## 1. Prepare the release branch

- [x] 1.1 Create `chore/release-v2-4-0` from `develop` and merge `origin/master` into it, resolving `README.md` with `--ours` if it conflicts. Verify: `git status` shows no unmerged paths and `grep -c '<<<<<<<' README.md` returns 0.
- [x] 1.2 Validate the catalog on the release branch. Verify: `python3 scripts/build_readme.py --validate` exits 0 and reports 275 tool records in 13 categories.
- [x] 1.3 Push the branch and open a PR to `master` with `--assignee @me`. Verify: `gh pr view` shows base `master`, head `chore/release-v2-4-0`, and assignee `@prawee`.

## 2. Publish the release

- [x] 2.1 Merge the release PR into `master`. Verify: `gh pr view` reports state `MERGED`.
- [x] 2.2 Wait for the `update-readme.yml` run on `master` to finish, then fast-forward the local checkout. Verify: `gh run list --branch master --limit 1` reports `conclusion` `success` and `git rev-list --left-right --count origin/master...origin/develop` is `0 0` after the back-merge.
- [x] 2.3 Create GitHub Release `v2.4.0` on `master`, marked latest, with notes grouping the 31 new tools by category and a Full Changelog link `v2.3.0...v2.4.0`. Verify: `gh release view v2.4.0` shows `isLatest` true and the notes list every new tool.

## 3. Sync and archive

- [x] 3.1 Back-merge `master` into `develop` through a PR with `--assignee @me`. Verify: `gh pr view` reports state `MERGED` and both branches are identical afterwards.
- [x] 3.2 Archive this change and sync the `release-process` spec if it changed. Verify: `openspec validate --all` passes and `openspec list` no longer shows `release-v2-4-0`.

## Workflow follow-up

- Confirm `master` and `develop` are identical and the working tree is clean before reporting the release.