# Design

## Version

`v2.2.1`, a patch bump from `v2.2.0`. Changes since `v2.2.0` are fixes only:

- PR #18: README refresh by workflow on `develop`; PR assignee rule in `AGENTS.md`
- PR #19: skills consolidated in `.agents/skills/`; README contributor text updated
- PR #20: shared `category_anchors()` for build and `--validate`; `<summary>` uses `html.escape`
- PR #21: `update-readme.yml` pulls the branch tip before building and retries rejected pushes (max 3, no rebase, no force-push)

## README conflict

None expected. `develop` already contains `master` through the `v2.2.0` back-merge (PR #17), and `git merge origin/master` on the release branch reported "Already up to date".

## Checks

`actionlint` (v1.7.12, via Docker image `rhysd/actionlint`) passes on `.github/workflows/update-readme.yml` with no findings.

## Steps

1. `chore/release-v2.2.1` from `develop`; `git merge origin/master`.
2. `python3 scripts/build_readme.py --validate` and `openspec validate --all`.
3. PR to `master` with `--assignee @me`.
4. After merge: `gh release create v2.2.1 --target master --latest` with notes in the `v2.2.0` format and a Full Changelog link `v2.2.0...v2.2.1`.
5. Back-merge `master` into `develop` via a PR with `--assignee @me`.
