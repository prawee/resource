# Tasks

## 1. Implement

- [x] 1.1 Add `category_anchors()` and use it in `make_readme()` and `--validate`.
- [x] 1.2 Use `html.escape` for the category name in `<summary>`.

## 2. Verify and commit

- [x] 2.1 `--validate` passes; the in-memory README is identical before and after.
- [x] 2.2 In memory, colliding names raise, and `<` is escaped to `&lt;` in `<summary>`.
- [x] 2.3 `openspec validate build-readme-validation`, then commit and push to `fix/build-readme-validation`.

## 3. Archive and PR

- [ ] 3.1 Archive this change and sync specs.
- [ ] 3.2 Open a PR to `develop` with `--assignee @me`.
