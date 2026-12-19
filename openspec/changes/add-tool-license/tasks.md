# Tasks

## 1. Script: accept and render the license field

- [ ] 1.1 Add `license` to `OPTIONAL_FIELDS` in `scripts/build_readme.py` and verify `python3 scripts/build_readme.py --validate` passes on the current catalog and fails on a temporary record with a malformed `license` line.
- [ ] 1.2 Append ` — License: <SPDX>` (Markdown-escaped) to README entries whose record has a `license` field in `make_readme()`, and verify with `--offline` on a scratch copy that an entry with a license ends with the text and an entry without one is byte-identical to today.

## 2. Script: fill licenses from GitHub

- [ ] 2.1 Add a `--licenses` mode that skips records with a `license`, fetches `license.spdx_id` via REST (reusing `open_with_retry` and token handling), and exits with a clear message when no token is set; verify by running without a token and with `GITHUB_TOKEN` against a two-record scratch `tools/` directory.
- [ ] 2.2 Write the SPDX value back as a new `license: "..."` line after the last front-matter key, leaving the rest of the file unchanged; verify with `git diff` on the scratch directory that only one line is added per record and that a second run changes nothing.
- [ ] 2.3 Report `NOASSERTION`, `null`, and 404 repositories on stderr and leave those records untouched; verify with a scratch record pointing at a non-existent repository.

## 3. Documentation

- [ ] 3.1 Update the generated README "Add a tool" front-matter example in `make_readme()` to include `license: "Optional SPDX identifier"` and verify the regenerated README shows it.
- [ ] 3.2 Update `.agents/skills/add-tool-to-catalog/SKILL.md` step 6 to list `license` as an optional field and note that `--licenses` can fill it later; verify the skill text matches the script's field list.

## 4. Integration check

- [ ] 4.1 Run `--licenses` with a token on the real catalog, review the unresolved list, run `--validate`, and confirm `git diff --stat` shows only added `license` lines in `tools/*.md`.

## Workflow follow-up

- Commit record changes as `Add license to tool records` on `develop`, let `update-readme.yml` regenerate README, then pull and confirm license text appears.
- Archive the change and sync the `tool-license` spec.
