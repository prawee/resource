# Tasks

## 1. Prepare release branch

- [ ] 1.1 Create `chore/release-v2-3-0` from `develop` and merge `origin/master`.
- [ ] 1.2 Resolve the expected `README.md` conflict by keeping the `develop` version (`git checkout --ours README.md && git add README.md`), then run `python3 scripts/build_readme.py --validate` and `openspec validate --all --strict`.
- [ ] 1.3 Push and open a PR to `master` with assignee `@me`.

## 2. Publish

- [ ] 2.1 After the PR is merged, create GitHub Release `v2.3.0` on `master` with notes in the `v2.2.1` format: the 7 new tools listed by category, one line describing the `tool-license` capability, and the Full Changelog link `v2.2.1...v2.3.0`.
- [ ] 2.2 Confirm `update-readme.yml` passed on `master` and that `gh api repos/prawee/resource/releases/latest` reports `v2.3.0`.
- [ ] 2.3 Open a PR from `master` to `develop` with assignee `@me`.
- [ ] 2.4 After that PR is merged, confirm `develop` and `master` hold the same files and the working tree is clean.

## 3. Archive

- [ ] 3.1 Archive this change and sync the `release-process` spec.
