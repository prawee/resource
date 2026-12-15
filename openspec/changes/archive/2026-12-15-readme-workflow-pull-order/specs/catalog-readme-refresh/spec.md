## ADDED Requirements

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
