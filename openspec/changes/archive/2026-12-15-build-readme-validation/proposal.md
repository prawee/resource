# Proposal

## Why

Two issues from the code review of `scripts/build_readme.py`:

1. `--validate` does not check category anchors. The duplicate-anchor check lives only in `make_readme()`, so two categories such as `Dev Ops` and `dev-ops` pass `--validate` (and PR validation in CI) but then fail the README build on `develop`.
2. The category name in `<summary>` is escaped with `md_escape`, which adds Markdown backslashes inside HTML. A name with `<`, `>`, or `&` would render as `\<` or produce broken HTML. It should use `html.escape`.

## What Changes

- Extract the anchor check into `category_anchors(category_names)`, used by both `make_readme()` and `--validate`.
- Use `html.escape` for the category name in `<summary>`.
- No change to README output for the current catalog.

## Capabilities

### New Capabilities

- `readme-build-validation`: what `--validate` guarantees about the README build, and how category names are escaped.

### Modified Capabilities

(none)

## Impact

- `scripts/build_readme.py`
