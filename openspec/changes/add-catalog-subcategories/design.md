# Design

## Context

See proposal.md - Why. Current state on `develop`: 276 records in 13 categories, every record carrying `description` and `license`. 70 records have no `subcategory`. `subcategory` is already an optional field in `scripts/build_readme.py`, and the README build groups entries by `category` then `subcategory`, so adding the field needs no script change.

The work is split per category, starting with `Document`, so each category can be reviewed and committed on its own.

## Goals / Non-Goals

**Goals**

- Give every record a `subcategory` that reflects its primary purpose, reusing an existing name in the same category before inventing a new one.
- Keep record filenames and `repository` values untouched, so no external link breaks.

**Non-Goals**

- No changes to `scripts/build_readme.py`, workflows, or specs.
- No new top-level categories.
- No re-classification of records that already have a `subcategory`.

## Decisions

**Populate the field in place, one category per commit.** Each category is an independent, reviewable unit and a bad mapping can be reverted without touching the others. Alternative considered: one commit for all 70 records, rejected because a 70-file diff is hard to review.

**Reuse an existing subcategory name within the same category before creating a new one.** `DevOps → Web Server` already exists and fits Caddy and Nginx; `Utils → Video` fits Remotion. Subcategory names are scoped per category, so `DevOps → Cloud` and a future `Utils → Cloud` would not collide. Alternative considered: a single global vocabulary, rejected because the README renders categories as separate trees.

**Rename `Utils → Scaping/Crawling` to `Scraping/Crawling`.** The current name is a typo. Only one record uses it, so the rename is cheap now and expensive later. Alternative considered: leave it, rejected because this change is the natural moment to fix it.

**Leave the two `Reference` records without a subcategory.** They are personal notes rather than products; any subcategory would be invented rather than derived. Alternative considered: a `Personal Notes` subcategory, rejected as it adds a name for two records with no future members.

**Assign by the record's own `description`, not by the repository's reputation.** This keeps the mapping reproducible from data already in the catalog.

## Risks / Trade-offs

- [README structure changes, so entries move between sections] → Record filenames and `repository` values are unchanged, so no link breaks; only the visual grouping moves.
- [A judgment-call mapping may be wrong] → Each category is committed separately, so a wrong mapping is a one-file revert.
- [Some records fit two subcategories] → Pick the one matching the record's stated primary purpose; note the alternative in the commit message when it was close.
- [Subcategory names could collide across categories and confuse readers] → Names are scoped per category in the README; reuse across categories only where the meaning is identical.

## Migration Plan

1. `Document` (8 records): add `Static Site Generator` and `Documentation Platform`.
2. `DevOps` (27), `Utils` (20), `Backend` (14), `Security` (1): same approach, one commit each.
3. Rename `Utils → Scaping/Crawling` to `Scraping/Crawling` with the `Utils` commit.
4. After each commit, let `update-readme.yml` refresh `README.md` and confirm the entries moved.

Rollback: revert the commit for the affected category. No data or schema is involved.

## Open Questions

None. The mapping for `Document` is settled; the remaining categories follow the same rule.