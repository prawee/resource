# Design

## Shared anchor check

```python
def category_anchors(category_names):
    anchors = {name: slugify(name) for name in category_names}
    if len(set(anchors.values())) != len(anchors):
        raise ValueError("Category names produce duplicate anchors; rename a category")
    return anchors
```

- `make_readme()` calls it instead of building anchors inline.
- `main()` with `--validate` calls it on the sorted unique category names before printing the success line, so a bad catalog exits non-zero in CI's PR `validate` job.

## Escaping in `<summary>`

`<summary>{html.escape(category)} (n)</summary>`. `html.escape` escapes `&`, `<`, `>`, and quotes. Subcategory headings (`#### ...`) and list items are Markdown, so they keep `md_escape`.

## Verification

- `--validate` passes on the current catalog.
- Generate the README in memory (offline stars) before and after the change and confirm the output is identical.
- In memory, check that two colliding category names make `category_anchors` raise, and that `<` in a category name becomes `&lt;` in `<summary>`.
