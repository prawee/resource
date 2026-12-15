## MODIFIED Requirements

### Requirement: Push to feature branch
Commits SHALL be pushed to the feature branch, not directly to `develop`, except tool additions, which are pushed directly to `develop`.

#### Scenario: Completing implementation
- **WHEN** implementation tasks are complete
- **THEN** the agent commits and pushes to the feature branch

#### Scenario: Archive and merge
- **WHEN** the change is archived
- **THEN** the agent reports the branch name and suggests creating a PR to `develop`

#### Scenario: Tool addition pushed to develop
- **WHEN** a tool record has been validated
- **THEN** the agent commits only that record, pushes it to `develop`, and lets the `update-readme.yml` workflow refresh `README.md` without opening a PR

## ADDED Requirements

### Requirement: PRs assigned to the user
Every pull request the agent opens SHALL be assigned to the authenticated user.

#### Scenario: Opening a PR
- **WHEN** the agent runs `gh pr create` for any base branch
- **THEN** the command includes `--assignee @me`
