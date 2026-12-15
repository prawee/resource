# catalog-readme-refresh Specification

## Purpose

Ensures README.md is regenerated and pushed whenever a new tool is added to the catalog, keeping the generated README in sync on the develop branch.

## Requirements

### Requirement: README refresh after tool addition
After a new tool record is committed and pushed, README.md SHALL be regenerated with live star counts and pushed. On `develop`, this is done by the `update-readme.yml` workflow; on other branches, or when the workflow fails, `scripts/update-readme.sh` is run.

#### Scenario: Tool added on develop
- **WHEN** a new tool record is pushed to `develop`
- **THEN** the agent does not run `scripts/update-readme.sh`, waits for the `update-readme.yml` run on that commit, pulls the bot's README commit, and confirms the new entry appears in README.md

#### Scenario: Workflow failed
- **WHEN** the `update-readme.yml` run for the pushed commit fails or does not start
- **THEN** the agent runs `scripts/update-readme.sh` to regenerate, commit, and push README.md

#### Scenario: Token available
- **WHEN** `scripts/update-readme.sh` runs and a GitHub token is available
- **THEN** the script fetches live star counts, regenerates README.md, commits it, and pushes to the current branch

#### Scenario: No token available
- **WHEN** `scripts/update-readme.sh` is needed and no GitHub token is available
- **THEN** the script is run with `--offline`, reusing existing star counts from README.md

### Requirement: Script handles branch safety
The update script SHALL refuse to run on `master` or `main`, and SHALL commit and push only to the current branch.

#### Scenario: Wrong branch
- **WHEN** the script is run on `master` or `main`
- **THEN** the script exits with an error and does not modify any files

#### Scenario: Other branch
- **WHEN** the script is run on any other branch
- **THEN** the script commits and pushes README.md to that branch

### Requirement: No duplicate README commits
The script SHALL not create an empty commit when README.md has no changes after regeneration.

#### Scenario: No changes
- **WHEN** README.md is regenerated but the content is identical
- **THEN** the script reports no changes and exits without committing

### Requirement: CI builds README from the latest branch tip
The `update-readme.yml` workflow SHALL generate `README.md` from the latest commit of the target branch, and SHALL push without rebasing or force-pushing. If the push is rejected because the branch moved, it SHALL regenerate from the new tip and retry, up to 3 attempts.

#### Scenario: Branch unchanged during the run
- **WHEN** no other commit lands on the branch while the job runs
- **THEN** the workflow commits the regenerated README and pushes on the first attempt

#### Scenario: Branch moved during the run
- **WHEN** another commit lands on the branch before the workflow pushes
- **THEN** the push is rejected, the workflow discards its README commit, fetches the new tip, regenerates README.md including the newer records, and pushes on a later attempt

#### Scenario: Retries exhausted
- **WHEN** the push is rejected 3 times
- **THEN** the job fails without force-pushing
