# Tasks

## 1. Update instructions

- [x] 1.1 Update `.agents/skills/add-tool-to-catalog/SKILL.md`: on `develop`, wait for `update-readme.yml` and pull instead of running `scripts/update-readme.sh`; keep the script as a fallback.
- [x] 1.2 Update `AGENTS.md`: describe the CI README refresh for tool additions and require `--assignee @me` for every PR.

## 2. Verify and commit

- [x] 2.1 Run `openspec validate workflow-readme-and-pr-assignee`.
- [x] 2.2 Commit and push to `chore/workflow-readme-and-pr-assignee`.

## 3. Archive and PR

- [ ] 3.1 Archive this change and sync specs.
- [ ] 3.2 Open a PR to `develop` with `--assignee @me`.
