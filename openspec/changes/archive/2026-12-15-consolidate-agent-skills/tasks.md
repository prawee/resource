# Tasks

## 1. Consolidate skills

- [x] 1.1 Delete `.github/skills/add-tool-to-catalog/SKILL.md` and `.github/skills/release-tag-and-notes/SKILL.md`.
- [x] 1.2 Update the README template in `scripts/build_readme.py` to "Add a tool with an AI agent" with a link to `.agents/skills/add-tool-to-catalog/SKILL.md`.

## 2. Verify and commit

- [x] 2.1 Run `python3 scripts/build_readme.py --validate` and preview the generated section without writing `README.md`.
- [x] 2.2 Confirm no remaining references to `.github/skills` outside `README.md` (which CI regenerates).
- [x] 2.3 Run `openspec validate consolidate-agent-skills`, then commit and push to `chore/consolidate-agent-skills`.

## 3. Archive and PR

- [x] 3.1 Archive this change and sync specs.
- [ ] 3.2 Open a PR to `develop` with `--assignee @me`.
