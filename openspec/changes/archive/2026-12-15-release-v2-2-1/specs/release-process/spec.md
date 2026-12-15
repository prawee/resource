## MODIFIED Requirements

### Requirement: README conflicts resolved with develop
When the release branch conflicts with `master` only in `README.md`, the release branch SHALL keep the `develop` version of `README.md` and pass catalog validation.

#### Scenario: Star-refresh divergence
- **WHEN** merging `origin/master` into the release branch conflicts only in `README.md`
- **THEN** the agent keeps the `develop` `README.md` and `python3 scripts/build_readme.py --validate` passes before the PR is opened

#### Scenario: Master already merged into develop
- **WHEN** merging `origin/master` into the release branch reports "Already up to date"
- **THEN** the agent skips conflict resolution and still runs `python3 scripts/build_readme.py --validate` before the PR is opened
