# Design

## Tool addition flow (new)

1. `git checkout develop && git pull --ff-only`
2. Check the repository, check for duplicates, choose a category, and create `tools/<owner>-<repo>.md`.
3. `python3 scripts/build_readme.py --validate`
4. Stage only the record, commit `Add <owner>/<repo> to catalog`, and `git push` to `develop`.
5. `bash scripts/update-readme.sh` (or `--offline`), which commits and pushes README to the current branch (`develop`).

No OpenSpec change, feature branch, or PR.

## Unchanged

- All other changes (scripts, workflows, skills, AGENTS.md) still use the OpenSpec lifecycle on a feature branch with a PR to `develop`.
- Never push to `master`/`main`; never force-push.
- `openspec/specs/tool-catalog/spec.md` (created by the Coolify addition) is left as is; future tool additions will not add requirements to it.
