# Proposal

## Why

`update-readme.yml` generates `README.md` from the checked-out commit, commits it, and only then runs `git pull --rebase` before pushing. If another commit lands on the branch while the job runs (for example, a tool record pushed during the star fetch):

- the rebase can conflict on `README.md` and fail the job, or
- the rebase succeeds but the pushed README was built without the newer tool records, so the catalog is stale until the next run.

The user chose to keep refreshing stars on both `master` and `develop`. Release conflicts on `README.md` stay and are handled by the `release-process` spec.

## What Changes

- Build `README.md` from the latest tip of the branch, not the triggering commit.
- If the push is rejected because the branch moved, discard the local README commit, fetch the new tip, regenerate, and retry, up to 3 attempts. No rebase, no force-push.
- Triggers, branches, and the PR `validate` job stay the same.

## Capabilities

### New Capabilities

(none)

### Modified Capabilities

- `catalog-readme-refresh`: CI builds README from the latest branch tip and retries on a rejected push.

## Impact

- `.github/workflows/update-readme.yml` (the `update-readme` job only)
