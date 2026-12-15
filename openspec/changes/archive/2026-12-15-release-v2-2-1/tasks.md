# Tasks

## 1. Prepare release branch

- [x] 1.1 Create `chore/release-v2.2.1` from `develop` and merge `origin/master` (already up to date).
- [x] 1.2 Run `python3 scripts/build_readme.py --validate` and `openspec validate --all` and confirm they pass.
- [x] 1.3 Push and open PR #22 to `master` with assignee `@me`.

## 2. Publish

- [ ] 2.1 After the PR is merged, create GitHub Release `v2.2.1` on `master` with notes in the `v2.2.0` format.
- [ ] 2.2 Open a PR from `master` to `develop` with assignee `@me`.

## 3. Archive

- [x] 3.1 Archive this change and sync the `release-process` spec.
