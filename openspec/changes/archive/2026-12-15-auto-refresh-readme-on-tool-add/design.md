# Design

## Context

See proposal.md for motivation. The `scripts/update-readme.sh` script already exists and handles branch checking, token resolution, README regeneration, commit, and push. The `add-tool-to-catalog` skill currently commits only the tool record and skips README regeneration.

## Goals / Non-Goals

**Goals:**
- Add a step to the skill that calls `scripts/update-readme.sh` after committing the tool record.
- Ensure all agents using the skill get a fresh README automatically.

**Non-Goals:**
- Changes to `scripts/update-readme.sh` or `scripts/build_readme.py`.
- Changes to the GitHub Actions workflow.
- Modifying the skill's existing steps 1–6.

## Decisions

1. **Call the script as a separate step after the tool record commit.** The script handles its own commit and push for README.md, keeping the two commits (tool record + README refresh) separate and traceable. Alternative: combine into one commit — rejected because it mixes concerns and makes the tool record harder to review.

2. **Fallback to `--offline` when no token is available.** The script already supports this. The skill instructs the agent to try the full refresh first, then fall back. Alternative: always use `--offline` — rejected because it defeats the purpose of getting live star counts.

## Risks / Trade-offs

- **Two commits per tool addition** → Acceptable; keeps tool record and README refresh as separate, reviewable changes.
- **Script requires a GitHub token for full refresh** → Mitigated by the `--offline` fallback already built into the script.
