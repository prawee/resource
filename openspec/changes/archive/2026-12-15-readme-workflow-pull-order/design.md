# Design

## Job steps

Replace "Refresh stars and README" and "Commit updated README" with one step:

```bash
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
for attempt in 1 2 3; do
  git fetch --depth=1 origin "$BRANCH"
  git checkout -B "$BRANCH" FETCH_HEAD
  python3 scripts/build_readme.py
  if git diff --quiet -- README.md; then
    echo "README.md is up to date."; exit 0
  fi
  git add README.md
  git commit -m "chore: refresh repository stars"
  if git push origin "HEAD:$BRANCH"; then exit 0; fi
  echo "Push rejected on attempt $attempt; retrying on the latest $BRANCH."
  sleep $((attempt * 5))
done
echo "Could not push README.md after 3 attempts." >&2
exit 1
```

- `BRANCH` is `${{ github.ref_name }}`: the pushed branch for `push`, and the default branch (`master`) for `schedule` and `workflow_dispatch`.
- After a commit the working tree is clean, so `checkout -B ... FETCH_HEAD` discards a rejected local commit and moves to the new tip.
- A plain `git push` with a non-fast-forward is rejected, never forced.
- The existing `concurrency` group (per ref, no cancel) already serialises runs, so retries only handle commits pushed by people.
- Each retry fetches stars again. Retries are rare, and 237 requests fits easily in the `GITHUB_TOKEN` rate limit.

## Verification

- Parse the YAML and confirm the job structure.
- `actionlint` if available.
- Run the loop locally against a throwaway bare repo: build a README on a stale clone, push a new commit from a second clone, and confirm the loop rebuilds from the new tip and pushes on attempt 2. Use `--offline` to avoid API calls.
