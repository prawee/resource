# Design

## README refresh for tool additions on develop

`update-readme.yml` runs on every push to `develop` that is not a README-only change, regenerates `README.md` with live stars, and pushes `chore: refresh repository stars`. Running `scripts/update-readme.sh` locally right after the push produces the same README and races the bot, so the local push fails.

New flow after `git push` of the record:

1. `gh run list --workflow update-readme.yml --branch develop --limit 1 --json status,conclusion,headSha` until the run for the pushed commit is `completed`. `gh run watch` also works.
2. `git pull --ff-only`, then confirm the new repository appears in `README.md`.
3. If the run failed or no run appeared, fall back to `bash scripts/update-readme.sh`, or `--offline` if no token is available.

## PR assignee

Every `gh pr create` the agent runs includes `--assignee @me`. This covers feature PRs to `develop`, release PRs to `master`, and back-merge PRs.

## Spec cleanup

`catalog-readme-refresh` still says the script must run only on `develop`. The script was changed in `openspec-first-workflow` to run on any branch except `master`/`main`. Update the requirement to match.

## Out of scope

- Stopping `master` and `develop` from diverging on `README.md`, for example by running star refresh only on one branch. That would change the workflow YAML and is a separate change.
