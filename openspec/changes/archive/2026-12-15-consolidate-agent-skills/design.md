# Design

## Single skill location

`.agents/skills/` is the only skill directory. The `.github/skills/` copies are deleted, not moved:

- `add-tool-to-catalog`: the `.agents` version is newer and replaces it.
- `release-tag-and-notes`: replaced by `openspec/specs/release-process/spec.md` and the `AGENTS.md` "Pull requests" section.

## README template

In `make_readme()` of `scripts/build_readme.py`, replace the "Add a tool with Copilot" block with:

- Heading `## Add a tool with an AI agent`
- Text: paste a GitHub repository URL and ask the agent to use the `add-tool-to-catalog` skill. The skill checks for duplicates, chooses a category, creates the record, validates it, pushes to `develop`, and CI refreshes the README.
- Link `.agents/skills/add-tool-to-catalog/SKILL.md` and `AGENTS.md`.

## README regeneration

Do not regenerate `README.md` on this branch. After the PR is merged, the push to `develop` triggers `update-readme.yml` (the change touches files other than `README.md`), and the workflow writes the new text.

## Verification

- `python3 scripts/build_readme.py --validate`
- `python3 scripts/build_readme.py --offline` into a temp copy is not possible because the script writes `README.md` in place, so preview by importing `make_readme` and grepping the output, without writing the file.
