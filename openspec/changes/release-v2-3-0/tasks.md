# Tasks

## 1. Prepare release branch

- [ ] 1.1 Create `chore/release-v2-3-0` from `develop` and merge `origin/master`.
- [ ] 1.2 If `README.md` conflicts, keep the `develop` version, then run `python3 scripts/build_readme.py --validate` and `openspec validate --all --strict`.
- [ ] 1.3 Push and open a PR to `master` with assignee `@me`.

## 2. Publish

- [ ] 2.1 After the PR is merged, create GitHub Release `v2.3.0` on `master` with notes in the `v2.2.1` format.
- [ ] 2.2 Open a PR from `master` to `develop` with assignee `@me`.

## 3. Archive

- [ ] 3.1 Archive this change and sync the `release-process` spec.
