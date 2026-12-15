# Tasks

## 1. Update AGENTS.md

- [ ] 1.1 Rewrite `AGENTS.md` to require OpenSpec for every change and branch-per-change. Verify the file contains the new workflow rules.

## 2. Update add-tool-to-catalog skill

- [ ] 2.1 Update `.agents/skills/add-tool-to-catalog/SKILL.md` to follow the OpenSpec lifecycle: create branch, create openspec change, implement, archive. Verify the skill references openspec commands.

## 3. Update update-readme.sh

- [ ] 3.1 Update `scripts/update-readme.sh` to use the current branch dynamically instead of hardcoding `develop`. Verify by running `--validate` and `--offline` on the feature branch.

## 4. Update GitHub Actions workflow

- [ ] 4.1 Update `.github/workflows/update-readme.yml` to trigger on `develop` push (for PR merges). Verify the YAML is valid.

## 5. Commit and push

- [ ] 5.1 Commit all changes and push to the feature branch.
