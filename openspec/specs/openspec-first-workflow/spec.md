# openspec-first-workflow Specification

## Purpose

All changes in this project must go through the OpenSpec proposal → implement → archive lifecycle, starting on a dedicated branch.

## Requirements

### Requirement: OpenSpec required for every change
Every change to the project SHALL go through the OpenSpec lifecycle: create a proposal, implement the tasks, then archive the change.

#### Scenario: New feature or fix requested
- **WHEN** a user requests a change to the project
- **THEN** the agent creates an OpenSpec change with a proposal before making any code or file changes

#### Scenario: Simple tool addition
- **WHEN** a user asks to add a GitHub repository to the catalog
- **THEN** the agent creates an OpenSpec change, implements the tool record, and archives the change

### Requirement: Branch per change
Every change SHALL start on a new branch created from `develop`.

#### Scenario: Starting a new change
- **WHEN** an OpenSpec change is created
- **THEN** the agent checks out a new branch from `develop` before making any edits

#### Scenario: Branch naming
- **WHEN** a new branch is created
- **THEN** the branch name follows the pattern `<type>/<short-description>` where type is one of `feat`, `fix`, `chore`, `docs`, `refactor`

### Requirement: Push to feature branch
Commits SHALL be pushed to the feature branch, not directly to `develop`.

#### Scenario: Completing implementation
- **WHEN** implementation tasks are complete
- **THEN** the agent commits and pushes to the feature branch

#### Scenario: Archive and merge
- **WHEN** the change is archived
- **THEN** the agent reports the branch name and suggests creating a PR to `develop`

### Requirement: Update script accepts branch parameter
The `scripts/update-readme.sh` script SHALL accept the current branch name dynamically instead of hardcoding `develop`.

#### Scenario: Running on feature branch
- **WHEN** the script is run on a feature branch
- **THEN** it commits and pushes to the current branch without error
