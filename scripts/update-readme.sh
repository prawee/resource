#!/usr/bin/env bash
# Update README.md with live star counts, then commit and push.
#
# Mirrors .github/workflows/update-readme.yml but runs locally.
# Requires: python3, git, and a GitHub token (GITHUB_TOKEN or GH_TOKEN env var,
# or an active `gh auth login` session).
#
# Usage:
#   ./scripts/update-readme.sh              # refresh, commit, push to current branch
#   ./scripts/update-readme.sh --offline    # reuse existing star counts, no API calls
#   ./scripts/update-readme.sh --validate   # only validate tool records
#   ./scripts/update-readme.sh --dry-run    # refresh README but skip commit/push
#
# Works on any branch except master/main. Pushes to the current branch.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

BRANCH="$(git branch --show-current)"
if [[ -z "$BRANCH" ]]; then
    echo "Error: could not determine current branch." >&2
    exit 1
fi
if [[ "$BRANCH" == "master" || "$BRANCH" == "main" ]]; then
    echo "Error: refusing to run on '$BRANCH'. Use a feature branch." >&2
    exit 1
fi

# --- Parse flags ---
OFFLINE=false
VALIDATE_ONLY=false
DRY_RUN=false

for arg in "$@"; do
    case "$arg" in
        --offline)  OFFLINE=true ;;
        --validate) VALIDATE_ONLY=true ;;
        --dry-run)  DRY_RUN=true ;;
        *) echo "Unknown flag: $arg" >&2; exit 1 ;;
    esac
done

# --- Validate mode ---
if $VALIDATE_ONLY; then
    echo "Validating tool records..."
    python3 scripts/build_readme.py --validate
    exit 0
fi

# --- Resolve token ---
TOKEN="${GITHUB_TOKEN:-${GH_TOKEN:-}}"
if [[ -z "$TOKEN" ]] && command -v gh &>/dev/null; then
    TOKEN="$(gh auth token 2>/dev/null || true)"
fi

if $OFFLINE; then
    echo "Offline mode: reusing star counts from README.md"
    python3 scripts/build_readme.py --offline
elif [[ -n "$TOKEN" ]]; then
    echo "Refreshing star counts via GitHub API..."
    GITHUB_TOKEN="$TOKEN" python3 scripts/build_readme.py
else
    echo "Error: no GitHub token found." >&2
    echo "Set GITHUB_TOKEN or GH_TOKEN, or run 'gh auth login'." >&2
    echo "Use --offline to skip API calls." >&2
    exit 1
fi

if $DRY_RUN; then
    echo "Dry run: README.md updated locally, skipping commit/push."
    exit 0
fi

# --- Commit and push ---
if git diff --quiet -- README.md; then
    echo "No changes to README.md — nothing to commit."
    exit 0
fi

git add README.md
git commit -m "chore: refresh repository stars"
git push

echo "Done. README.md updated and pushed to origin/$BRANCH."
