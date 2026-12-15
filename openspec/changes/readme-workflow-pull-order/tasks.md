# Tasks

## 1. Implement

- [x] 1.1 Replace the build and commit steps in `.github/workflows/update-readme.yml` with the fetch, build, push, and retry loop.

## 2. Verify and commit

- [x] 2.1 Parse the workflow YAML; run `actionlint` if available.
- [x] 2.2 Simulate the loop locally with a throwaway bare repo and `--offline`, including a push that is rejected once.
- [x] 2.3 `openspec validate readme-workflow-pull-order`, then commit and push to `fix/readme-workflow-pull-order`.

## 3. Archive and PR

- [ ] 3.1 Archive this change and sync specs.
- [ ] 3.2 Open a PR to `develop` with `--assignee @me`.
