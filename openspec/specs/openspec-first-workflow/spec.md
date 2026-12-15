# openspec-first-workflow Specification

## Purpose

All changes in this project must go through the OpenSpec proposal → implement → archive lifecycle, starting on a dedicated branch.

## Requirements

### Requirement: OpenSpec required for every change
Every change to the project SHALL go through the OpenSpec lifecycle: create a proposal, implement the tasks, then archive the change. Adding a tool record to the catalog is exempt from this lifecycle.

#### Scenario: New feature or fix requested
- **WHEN** a user requests a change to the project
- **THEN** the agent creates an OpenSpec change with a proposal before making any code or file changes

#### Scenario: Simple tool addition
- **WHEN** a user asks to add a GitHub repository to the catalog
- **THEN** the agent adds the tool record without creating an OpenSpec change

### Requirement: Branch per change
Every change SHALL start on a new branch created from `develop`, except tool additions, which are made directly on `develop`.

#### Scenario: Starting a new change
- **WHEN** an OpenSpec change is created
- **THEN** the agent checks out a new branch from `develop` before making any edits

#### Scenario: Branch naming
- **WHEN** a new branch is created
- **THEN** the branch name follows the pattern `<type>/<short-description>` where type is one of `feat`, `fix`, `chore`, `docs`, `refactor`

#### Scenario: Tool addition on develop
- **WHEN** a user asks to add a GitHub repository to the catalog
- **THEN** the agent updates `develop` from the remote and makes the change on `develop` without creating a branch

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

### Requirement: Update script accepts branch parameter
The `scripts/update-readme.sh` script SHALL accept the current branch name dynamically instead of hardcoding `develop`.

#### Scenario: Running on feature branch
- **WHEN** the script is run on a feature branch
- **THEN** it commits and pushes to the current branch without error

### Requirement: PRs assigned to the user
Every pull request the agent opens SHALL be assigned to the authenticated user.

#### Scenario: Opening a PR
- **WHEN** the agent runs `gh pr create` for any base branch
- **THEN** the command includes `--assignee @me`
