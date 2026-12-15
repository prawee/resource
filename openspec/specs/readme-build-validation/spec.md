# readme-build-validation Specification

## Purpose

Ensures `scripts/build_readme.py --validate` catches every catalog problem that would break the README build, and that generated HTML is escaped correctly.

## Requirements

### Requirement: Validate checks category anchors
`python3 scripts/build_readme.py --validate` SHALL fail when two category names produce the same anchor, using the same check as the README build.

#### Scenario: Colliding category names
- **WHEN** two categories slugify to the same anchor
- **THEN** `--validate` exits with an error naming the problem, and the README build fails with the same error

#### Scenario: Current catalog
- **WHEN** all category anchors are unique
- **THEN** `--validate` passes

### Requirement: HTML escaping in summary
The category name inside the `<summary>` element SHALL be HTML-escaped, not Markdown-escaped.

#### Scenario: Special characters
- **WHEN** a category name contains `<`, `>`, or `&`
- **THEN** the `<summary>` contains `&lt;`, `&gt;`, or `&amp;`, with no Markdown backslashes
