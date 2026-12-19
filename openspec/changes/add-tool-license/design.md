# Design

## Context

See proposal.md - Why. Today `scripts/build_readme.py` knows the fields `name`, `category`, `repository` (required) and `subcategory`, `description` (optional); any other key fails validation. README entries are `- [name](url) — <badges> — <description>`. There are 244 records, none with a license. The GitHub REST API returns `license.spdx_id` per repository (`"NOASSERTION"` when the license is not recognised, `null` when there is none). `scripts/update-readme.sh` and `update-readme.yml` call the build script without new flags, so they are unaffected.

## Goals / Non-Goals

**Goals:**
- One new optional field, filled once from GitHub, shown as text.
- The fill step is repeatable: running it again changes nothing.

**Non-Goals:**
- No license badge, no license filter or grouping in README.
- No automatic license refresh in CI or `update-readme.sh`; licenses change rarely and a manual run is enough.
- No change to validation of existing fields or to category/subcategory rules.

## Decisions

1. **Field is optional, not required.** Making it required would break all 244 records and every future addition before the fill step runs. Alternative: required field with a `"Unknown"` default - rejected because it hides genuinely unlicensed repos.

2. **Text, not a badge.** The user chose plain text. Format: append ` — License: <SPDX>` to the entry line, after the description, Markdown-escaped like the description. Records without a license keep today's line exactly, so the diff for them is empty.

3. **Separate `--licenses` mode, not part of the build.** The build script is called by CI daily; fetching 244 REST endpoints there would be slow and rate-limited. `--licenses` reads records, skips those with a license, fetches `license.spdx_id` via REST (reusing `open_with_retry` and the token handling of `rest_stars`), and rewrites only the front-matter block of each file, preserving the rest of the file byte-for-byte. Alternative: GraphQL `licenseInfo` in one batch - REST is simpler and the existing `rest_stars` already handles redirects and 404s the same way.

4. **Write-back is a targeted text edit.** Insert `license: "<SPDX>"` as a new line after the last existing front-matter key, keeping the file's quoting style (`"value"`). The file is rewritten only when the value changes, so re-running is a no-op.

5. **`NOASSERTION` and `null` are unresolved.** They are reported on stderr and the record is left without the field, so a human can decide. Alternative: write `Other` - rejected because it is not factual.

6. **Unauthenticated budget.** 244 records exceed the 60/hour unauthenticated REST limit, so `--licenses` requires `GITHUB_TOKEN`/`GH_TOKEN` and exits with a clear message otherwise, mirroring `fetch_stars`.

## Risks / Trade-offs

- [GitHub license data is imperfect (monorepos, dual licences, custom text)] → SPDX value is what GitHub reports; unresolved cases are listed for manual review.
- [Rewriting 244 files produces a large commit] → one commit `Add license to tool records`, only front-matter lines change; review with `git diff --stat` and `git diff tools/ | head`.
- [A record's license goes stale] → out of scope; re-run `--licenses` after deleting the field if needed.

## Migration Plan

1. Implement script changes; `--validate` passes with the field absent everywhere.
2. Run `--licenses` with a token; review unresolved list.
3. Commit record changes, then let CI regenerate README (or run `scripts/update-readme.sh` locally only if CI fails).
4. Rollback: `git revert` the record commit; README regenerates without license text.
