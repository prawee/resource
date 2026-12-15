# Tasks

## 1. Update skill workflow

- [x] 1.1 Edit `.agents/skills/add-tool-to-catalog/SKILL.md` to add step 8 that runs `bash scripts/update-readme.sh` after the tool record commit, with `--offline` fallback when no token is available. Verify the file contains the new step and the old step 7–8 text is replaced.

## 2. Verify

- [x] 2.1 Run `bash scripts/update-readme.sh --validate` and confirm it passes. Run `bash scripts/update-readme.sh --offline` and confirm README.md is regenerated without errors.
