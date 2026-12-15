# Tasks

## 1. Prepare release branch

- [x] 1.1 Create `chore/release-v2.2.0` from `develop` and merge `origin/master`, keeping the `develop` `README.md`.
- [x] 1.2 Run `python3 scripts/build_readme.py --validate` and confirm it passes.
- [x] 1.3 Push and open PR #16 to `master` with assignee `@me`.

## 2. Publish

- [ ] 2.1 After PR #16 is merged, create GitHub Release `v2.2.0` on `master` with notes in the `v2.1.3` format.
- [ ] 2.2 Open a PR from `master` to `develop` with assignee `@me`.

## 3. Archive

- [x] 3.1 Archive this change and sync the `release-process` spec.
