# Proposal

## Why

Catalog entries do not say what license each project uses, so a reader cannot tell from the catalog whether a tool is MIT, Apache-2.0, or has no license at all. The `license` field will let every entry state its license and let the README show it.

## What Changes

- Add an optional `license` field to tool records in `tools/*.md`.
- `scripts/build_readme.py` accepts `license` as a known field and appends it as plain text at the end of each README entry (not a badge).
- New `--licenses` mode: for records without a `license` field, fetch `license.spdx_id` from the GitHub REST API and write the value back into the record file. Records that already have a `license` are left untouched.
- `--validate` passes with or without `license` on any record.
- Update the README "Add a tool" example and the `add-tool-to-catalog` skill to mention the `license` field.

## Capabilities

### New Capabilities

- `tool-license`: the optional `license` field on tool records, how it is filled from GitHub, and how it is shown in README entries.

### Modified Capabilities

(none)

## Impact

- `scripts/build_readme.py`: new optional field, new `--licenses` mode, README line format
- All `tools/*.md` files: a `license` line is added to records that lack one
- `README.md`: regenerated with license text per entry
- `.agents/skills/add-tool-to-catalog/SKILL.md` and the generated README "Add a tool" section
- No change to `update-readme.yml`, `scripts/update-readme.sh`, or validation rules for existing fields
