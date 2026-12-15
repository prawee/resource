# tool-catalog Specification

## Purpose

Defines which tools the catalog lists and where each is placed, so every entry is a single validated record.

## Requirements

### Requirement: Coolify catalog entry

The catalog SHALL include `coollabsio/coolify` as a single record in category `DevOps`.

#### Scenario: Record exists and validates

- **WHEN** `python3 scripts/build_readme.py --validate` runs
- **THEN** `tools/coollabsio-coolify.md` passes validation with `repository: "coollabsio/coolify"` and no duplicate repository
