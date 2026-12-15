# catalog-readme-refresh Specification

## Purpose

Ensures README.md is regenerated and pushed whenever a new tool is added to the catalog, keeping the generated README in sync on the develop branch.

## Requirements

### Requirement: README refresh after tool addition
After a new tool record is committed and pushed, the system SHALL run `scripts/update-readme.sh` to regenerate README.md with live star counts and push the updated README.

#### Scenario: Token available
- **WHEN** a new tool record is committed and a GitHub token is available
- **THEN** the script fetches live star counts, regenerates README.md, commits it, and pushes to develop

#### Scenario: No token available
- **WHEN** a new tool record is committed and no GitHub token is available
- **THEN** the script falls back to offline mode, reusing existing star counts from README.md

### Requirement: Script handles branch safety
The update script SHALL verify the current branch is `develop` before committing or pushing, and SHALL refuse to run on other branches.

#### Scenario: Wrong branch
- **WHEN** the script is run on a branch other than develop
- **THEN** the script exits with an error and does not modify any files

### Requirement: No duplicate README commits
The script SHALL not create an empty commit when README.md has no changes after regeneration.

#### Scenario: No changes
- **WHEN** README.md is regenerated but the content is identical
- **THEN** the script reports no changes and exits without committing
