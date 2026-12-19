# tool-license Specification

## Purpose
Defines the optional `license` field on catalog tool records: how it is filled from GitHub, how it is validated, and how it appears in generated README entries.

## Requirements

### Requirement: Optional license field on tool records
Tool records SHALL accept an optional `license` field. `python3 scripts/build_readme.py --validate` SHALL pass for records with and without it, and SHALL fail for a record whose `license` line is malformed or duplicated like any other front-matter field.

#### Scenario: Record without license
- **WHEN** a tool record has no `license` field
- **THEN** `--validate` passes

#### Scenario: Record with license
- **WHEN** a tool record has `license: "MIT"`
- **THEN** `--validate` passes and the value is available to the README build

#### Scenario: Malformed license line
- **WHEN** a tool record has a `license` line without a value separator
- **THEN** `--validate` fails with an error naming the file and line

### Requirement: License filled from GitHub into record files
`python3 scripts/build_readme.py --licenses` SHALL add a `license` field to every record that lacks one, using the SPDX identifier reported by the GitHub API for that repository, and SHALL write the value back into the record file. Records that already have a `license` SHALL be left unchanged. A repository whose license GitHub cannot identify SHALL be reported and left without a `license` field.

#### Scenario: Record without license
- **WHEN** `--licenses` runs and a record has no `license` field
- **THEN** the record file gains a `license` line with the SPDX identifier from GitHub, placed after the existing fields

#### Scenario: Record already has a license
- **WHEN** `--licenses` runs and a record already has a `license` field
- **THEN** the record file is not modified

#### Scenario: Unknown license
- **WHEN** GitHub reports no license or `NOASSERTION` for a repository
- **THEN** the record is left without a `license` field and the run reports the repository as unresolved

#### Scenario: Repository not found
- **WHEN** GitHub returns 404 for a repository
- **THEN** the run reports it and continues with the remaining records

### Requirement: License shown as text in README entries
Each README entry SHALL end with its license as plain text when the record has a `license` field, and SHALL be unchanged from today when it does not.

#### Scenario: Entry with license
- **WHEN** a record has `license: "MIT"`
- **THEN** its README line ends with `— License: MIT` after the description

#### Scenario: Entry without license
- **WHEN** a record has no `license` field
- **THEN** its README line has no license text
